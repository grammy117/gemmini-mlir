from xdsl.dialects.builtin import IntegerAttr, IntegerType, Signedness
from xdsl.ir import Dialect
from xdsl.irdl import IRDLOperation, attr_def, irdl_op_definition
from xdsl.utils.exceptions import VerifyException
import json
from pathlib import Path
catalog = json.loads(Path(__file__).with_name("machine.json").read_text())
U64 = IntegerType(64, Signedness.UNSIGNED)
def _pack(fields, values):
    if set(values) != {field["name"] for field in fields}:
        raise ValueError("supply exactly the operands in the declared layout")
    result = 0
    for field in fields:
        value, bits = values[field["name"]], field["width"]
        if (type(value) is not int or not field.get("minimum", 0) <= value <= field.get("maximum", (1 << bits) - 1)
                or value % field.get("step", 1)):
            raise ValueError(f"{field['name']}: value does not fit its bounds or alignment")
        result |= value << field["offset"]
    return result

def _extract(fields, value):
    return {field["name"]: (value >> field["offset"]) & ((1 << field["width"]) - 1) for field in fields}

def decode(modes, word):
    for mode in modes:
        if type(word) is int and 0 <= word < 1 << mode["width"] and word & mode["mask"] == mode["match"]:
            return mode["id"], _extract(mode.get("operands", ()), word)
    raise ValueError("no instruction matches the supplied word")

def encode(modes, name, operands):
    mode = next((row for row in modes if row["id"] == name), None)
    if mode is None:
        raise ValueError(f"unknown instruction {name!r}")
    word = mode["match"] | _pack(mode.get("operands", ()), operands)
    if decode(modes, word)[0] != name:
        raise ValueError("encoded word selects an earlier instruction")
    return word

def decode_payload(mode, values):
    for form in mode.get("payloads", ()):
        decoded = {}
        for register in form["registers"]:
            value = values.get(register["register"])
            if type(value) is not int or not 0 <= value < 1 << register["width"]:
                raise ValueError(f"supply a valid {register['width']}-bit {register['register']}")
            decoded[register["register"]] = _extract(register["fields"], value)
        selector = form.get("selector")
        if selector and decoded[selector["register"]][selector["field"]] != selector["value"]:
            continue
        return form["name"], decoded
    raise ValueError("no described payload form matches")

def encode_payload(mode, name, operands):
    form = next((row for row in mode.get("payloads", ()) if row["name"] == name), None)
    if form is None or set(operands) != {r["register"] for r in form["registers"]}:
        raise ValueError("unknown payload or wrong register operands")
    selector, values = form.get("selector"), {}
    for register in form["registers"]:
        fields = dict(operands[register["register"]])
        if selector and selector["register"] == register["register"]:
            supplied = fields.setdefault(selector["field"], selector["value"])
            if supplied != selector["value"]:
                raise ValueError("payload selector conflicts with operands")
        values[register["register"]] = _pack(register["fields"], fields)
    if decode_payload(mode, values)[0] != name:
        raise ValueError("encoded registers select an earlier payload form")
    return values

def encode_operation(modes, descriptor, values):
    if values.keys() != descriptor["attributes"].keys():
        raise ValueError("machine fields differ from the operation signature")
    groups = {"word": {}}
    mode = next(m for m in modes if m["id"] == descriptor["mode"])
    for key, (lo, hi, step, group, field, _) in descriptor["attributes"].items():
        value = values[key]
        if type(value) is not int or not lo <= value <= hi or value % step:
            raise ValueError(f"{key} outside its encoded domain")
        groups.setdefault(group, {})[field] = value
    result = {"word": encode(modes, mode["id"], groups.pop("word"))}
    if descriptor["payload"]:
        form = next(f for f in mode["payloads"] if f["name"] == descriptor["payload"])
        for register in form["registers"]:
            groups.setdefault(register["register"], {})
        result.update(encode_payload(mode, form["name"], groups))
    return result


@irdl_op_definition
class Inst_config_execute(IRDLOperation):
    name = "gemmini_isa.config_execute"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_config_type = attr_def(IntegerAttr[U64])
    rs1_dataflow = attr_def(IntegerAttr[U64])
    rs1_activation = attr_def(IntegerAttr[U64])
    rs1_strides_only = attr_def(IntegerAttr[U64])
    rs1_transpose_a = attr_def(IntegerAttr[U64])
    rs1_transpose_b = attr_def(IntegerAttr[U64])
    rs1_a_stride = attr_def(IntegerAttr[U64])
    rs1_accumulator_scale_bits = attr_def(IntegerAttr[U64])
    rs2_input_shift = attr_def(IntegerAttr[U64])
    rs2_relu6_shift = attr_def(IntegerAttr[U64])
    rs2_c_stride = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["config_execute"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_config_load(IRDLOperation):
    name = "gemmini_isa.config_load"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_config_type = attr_def(IntegerAttr[U64])
    rs1_shrink = attr_def(IntegerAttr[U64])
    rs1_state = attr_def(IntegerAttr[U64])
    rs1_pixel_repeats = attr_def(IntegerAttr[U64])
    rs1_block_stride = attr_def(IntegerAttr[U64])
    rs1_scale_bits = attr_def(IntegerAttr[U64])
    rs2_host_stride_bytes = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["config_load"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_config_store(IRDLOperation):
    name = "gemmini_isa.config_store"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_config_type = attr_def(IntegerAttr[U64])
    rs1_activation = attr_def(IntegerAttr[U64])
    rs1_pool_stride = attr_def(IntegerAttr[U64])
    rs1_pool_size = attr_def(IntegerAttr[U64])
    rs1_upper_padding = attr_def(IntegerAttr[U64])
    rs1_left_padding = attr_def(IntegerAttr[U64])
    rs1_pool_out_dim = attr_def(IntegerAttr[U64])
    rs1_pool_out_rows = attr_def(IntegerAttr[U64])
    rs1_pool_out_columns = attr_def(IntegerAttr[U64])
    rs1_out_rows = attr_def(IntegerAttr[U64])
    rs1_out_columns = attr_def(IntegerAttr[U64])
    rs2_host_stride_bytes = attr_def(IntegerAttr[U64])
    rs2_accumulator_scale_bits = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["config_store"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_config_normalization(IRDLOperation):
    name = "gemmini_isa.config_normalization"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_config_type = attr_def(IntegerAttr[U64])
    rs1_statistics_id = attr_def(IntegerAttr[U64])
    rs1_activation_msb = attr_def(IntegerAttr[U64])
    rs1_statistics_id_only = attr_def(IntegerAttr[U64])
    rs1_constant_type = attr_def(IntegerAttr[U64])
    rs1_constant = attr_def(IntegerAttr[U64])
    rs2_qb = attr_def(IntegerAttr[U64])
    rs2_qc = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["config_normalization"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_mvin2(IRDLOperation):
    name = "gemmini_isa.mvin2"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_host_address = attr_def(IntegerAttr[U64])
    rs2_destination_row = attr_def(IntegerAttr[U64])
    rs2_destination_garbage = attr_def(IntegerAttr[U64])
    rs2_destination_norm_command = attr_def(IntegerAttr[U64])
    rs2_destination_read_full = attr_def(IntegerAttr[U64])
    rs2_destination_accumulate = attr_def(IntegerAttr[U64])
    rs2_destination_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_destination_columns = attr_def(IntegerAttr[U64])
    rs2_destination_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["mvin2"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_mvin(IRDLOperation):
    name = "gemmini_isa.mvin"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_host_address = attr_def(IntegerAttr[U64])
    rs2_destination_row = attr_def(IntegerAttr[U64])
    rs2_destination_garbage = attr_def(IntegerAttr[U64])
    rs2_destination_norm_command = attr_def(IntegerAttr[U64])
    rs2_destination_read_full = attr_def(IntegerAttr[U64])
    rs2_destination_accumulate = attr_def(IntegerAttr[U64])
    rs2_destination_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_destination_columns = attr_def(IntegerAttr[U64])
    rs2_destination_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["mvin"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_mvin3(IRDLOperation):
    name = "gemmini_isa.mvin3"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_host_address = attr_def(IntegerAttr[U64])
    rs2_destination_row = attr_def(IntegerAttr[U64])
    rs2_destination_garbage = attr_def(IntegerAttr[U64])
    rs2_destination_norm_command = attr_def(IntegerAttr[U64])
    rs2_destination_read_full = attr_def(IntegerAttr[U64])
    rs2_destination_accumulate = attr_def(IntegerAttr[U64])
    rs2_destination_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_destination_columns = attr_def(IntegerAttr[U64])
    rs2_destination_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["mvin3"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_mvout(IRDLOperation):
    name = "gemmini_isa.mvout"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_host_address = attr_def(IntegerAttr[U64])
    rs2_source_row = attr_def(IntegerAttr[U64])
    rs2_source_garbage = attr_def(IntegerAttr[U64])
    rs2_source_norm_command = attr_def(IntegerAttr[U64])
    rs2_source_read_full = attr_def(IntegerAttr[U64])
    rs2_source_accumulate = attr_def(IntegerAttr[U64])
    rs2_source_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_source_columns = attr_def(IntegerAttr[U64])
    rs2_source_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["mvout"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_store_spad(IRDLOperation):
    name = "gemmini_isa.store_spad"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_destination_row = attr_def(IntegerAttr[U64])
    rs1_destination_garbage = attr_def(IntegerAttr[U64])
    rs1_destination_norm_command = attr_def(IntegerAttr[U64])
    rs1_destination_read_full = attr_def(IntegerAttr[U64])
    rs1_destination_accumulate = attr_def(IntegerAttr[U64])
    rs1_destination_is_accumulator = attr_def(IntegerAttr[U64])
    rs1_stride = attr_def(IntegerAttr[U64])
    rs2_source_row = attr_def(IntegerAttr[U64])
    rs2_source_garbage = attr_def(IntegerAttr[U64])
    rs2_source_norm_command = attr_def(IntegerAttr[U64])
    rs2_source_read_full = attr_def(IntegerAttr[U64])
    rs2_source_accumulate = attr_def(IntegerAttr[U64])
    rs2_source_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_source_columns = attr_def(IntegerAttr[U64])
    rs2_source_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["store_spad"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_compute_preloaded(IRDLOperation):
    name = "gemmini_isa.compute_preloaded"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_a_row = attr_def(IntegerAttr[U64])
    rs1_a_garbage = attr_def(IntegerAttr[U64])
    rs1_a_norm_command = attr_def(IntegerAttr[U64])
    rs1_a_read_full = attr_def(IntegerAttr[U64])
    rs1_a_accumulate = attr_def(IntegerAttr[U64])
    rs1_a_is_accumulator = attr_def(IntegerAttr[U64])
    rs1_a_columns = attr_def(IntegerAttr[U64])
    rs1_a_rows = attr_def(IntegerAttr[U64])
    rs2_b_row = attr_def(IntegerAttr[U64])
    rs2_b_garbage = attr_def(IntegerAttr[U64])
    rs2_b_norm_command = attr_def(IntegerAttr[U64])
    rs2_b_read_full = attr_def(IntegerAttr[U64])
    rs2_b_accumulate = attr_def(IntegerAttr[U64])
    rs2_b_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_b_columns = attr_def(IntegerAttr[U64])
    rs2_b_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["compute_preloaded"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_compute_accumulate(IRDLOperation):
    name = "gemmini_isa.compute_accumulate"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_a_row = attr_def(IntegerAttr[U64])
    rs1_a_garbage = attr_def(IntegerAttr[U64])
    rs1_a_norm_command = attr_def(IntegerAttr[U64])
    rs1_a_read_full = attr_def(IntegerAttr[U64])
    rs1_a_accumulate = attr_def(IntegerAttr[U64])
    rs1_a_is_accumulator = attr_def(IntegerAttr[U64])
    rs1_a_columns = attr_def(IntegerAttr[U64])
    rs1_a_rows = attr_def(IntegerAttr[U64])
    rs2_b_row = attr_def(IntegerAttr[U64])
    rs2_b_garbage = attr_def(IntegerAttr[U64])
    rs2_b_norm_command = attr_def(IntegerAttr[U64])
    rs2_b_read_full = attr_def(IntegerAttr[U64])
    rs2_b_accumulate = attr_def(IntegerAttr[U64])
    rs2_b_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_b_columns = attr_def(IntegerAttr[U64])
    rs2_b_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["compute_accumulate"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_preload(IRDLOperation):
    name = "gemmini_isa.preload"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_preload_row = attr_def(IntegerAttr[U64])
    rs1_preload_garbage = attr_def(IntegerAttr[U64])
    rs1_preload_norm_command = attr_def(IntegerAttr[U64])
    rs1_preload_read_full = attr_def(IntegerAttr[U64])
    rs1_preload_accumulate = attr_def(IntegerAttr[U64])
    rs1_preload_is_accumulator = attr_def(IntegerAttr[U64])
    rs1_preload_columns = attr_def(IntegerAttr[U64])
    rs1_preload_rows = attr_def(IntegerAttr[U64])
    rs2_destination_row = attr_def(IntegerAttr[U64])
    rs2_destination_garbage = attr_def(IntegerAttr[U64])
    rs2_destination_norm_command = attr_def(IntegerAttr[U64])
    rs2_destination_read_full = attr_def(IntegerAttr[U64])
    rs2_destination_accumulate = attr_def(IntegerAttr[U64])
    rs2_destination_is_accumulator = attr_def(IntegerAttr[U64])
    rs2_destination_columns = attr_def(IntegerAttr[U64])
    rs2_destination_rows = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["preload"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_accumulate = attr_def(IntegerAttr[U64])
    rs1_full_c = attr_def(IntegerAttr[U64])
    rs1_low_d = attr_def(IntegerAttr[U64])
    rs1_activation = attr_def(IntegerAttr[U64])
    rs1_b_scratchpad = attr_def(IntegerAttr[U64])
    rs1_a_scratchpad = attr_def(IntegerAttr[U64])
    rs2_transpose_a = attr_def(IntegerAttr[U64])
    rs2_transpose_b = attr_def(IntegerAttr[U64])
    rs2_residual_add = attr_def(IntegerAttr[U64])
    rs2_skip_load_a = attr_def(IntegerAttr[U64])
    rs2_skip_load_b = attr_def(IntegerAttr[U64])
    rs2_skip_load_d = attr_def(IntegerAttr[U64])
    rs2_skip_execute = attr_def(IntegerAttr[U64])
    rs2_skip_store = attr_def(IntegerAttr[U64])
    rs2_advance_accumulator = attr_def(IntegerAttr[U64])
    rs2_scratchpad_only = attr_def(IntegerAttr[U64])
    rs2_c_scratchpad_address = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws_config_bounds(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS_CONFIG_BOUNDS.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws_config_bounds"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_pad_i = attr_def(IntegerAttr[U64])
    rs1_pad_j = attr_def(IntegerAttr[U64])
    rs1_pad_k = attr_def(IntegerAttr[U64])
    rs2_max_i = attr_def(IntegerAttr[U64])
    rs2_max_j = attr_def(IntegerAttr[U64])
    rs2_max_k = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws_config_bounds"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws_config_addrs_ab(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS_CONFIG_ADDRS_AB.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws_config_addrs_ab"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_a_address = attr_def(IntegerAttr[U64])
    rs2_b_address = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws_config_addrs_ab"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws_config_addrs_dc(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS_CONFIG_ADDRS_DC.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws_config_addrs_dc"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_d_address = attr_def(IntegerAttr[U64])
    rs2_c_address = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws_config_addrs_dc"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws_config_strides_ab(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS_CONFIG_STRIDES_AB.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws_config_strides_ab"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_a_stride = attr_def(IntegerAttr[U64])
    rs2_b_stride = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws_config_strides_ab"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws_config_strides_dc(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS_CONFIG_STRIDES_DC.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws_config_strides_dc"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_d_stride = attr_def(IntegerAttr[U64])
    rs2_c_stride = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws_config_strides_dc"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws_config_spad_ab(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS_CONFIG_SPAD_AB.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws_config_spad_ab"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_a_start = attr_def(IntegerAttr[U64])
    rs2_b_end = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws_config_spad_ab"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_ws_config_spad_c(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_WS_CONFIG_SPAD_C.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_ws_config_spad_c"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_ws_config_spad_c"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_conv_ws(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_CONV_WS.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_conv_ws"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_no_bias = attr_def(IntegerAttr[U64])
    rs1_rotate_weights = attr_def(IntegerAttr[U64])
    rs1_transpose_output_1203 = attr_def(IntegerAttr[U64])
    rs1_transpose_weight_1203 = attr_def(IntegerAttr[U64])
    rs1_transpose_weight_0132 = attr_def(IntegerAttr[U64])
    rs1_transpose_input_3120 = attr_def(IntegerAttr[U64])
    rs1_depthwise = attr_def(IntegerAttr[U64])
    rs1_max_pixels_per_row = attr_def(IntegerAttr[U64])
    rs1_b_scratchpad = attr_def(IntegerAttr[U64])
    rs1_a_scratchpad = attr_def(IntegerAttr[U64])
    rs2_no_pool = attr_def(IntegerAttr[U64])
    rs2_downsample = attr_def(IntegerAttr[U64])
    rs2_input_dilated = attr_def(IntegerAttr[U64])
    rs2_activation = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_conv_ws"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_conv_ws_config_1(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_1.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_conv_ws_config_1"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_batch = attr_def(IntegerAttr[U64])
    rs1_input_rows = attr_def(IntegerAttr[U64])
    rs1_input_channels = attr_def(IntegerAttr[U64])
    rs1_output_channels = attr_def(IntegerAttr[U64])
    rs2_output_rows = attr_def(IntegerAttr[U64])
    rs2_pool_output_rows = attr_def(IntegerAttr[U64])
    rs2_output_columns = attr_def(IntegerAttr[U64])
    rs2_stride = attr_def(IntegerAttr[U64])
    rs2_padding = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_conv_ws_config_1"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_conv_ws_config_2(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_2.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_conv_ws_config_2"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_pool_padding = attr_def(IntegerAttr[U64])
    rs1_pool_stride = attr_def(IntegerAttr[U64])
    rs1_pool_size = attr_def(IntegerAttr[U64])
    rs1_pool_output_columns = attr_def(IntegerAttr[U64])
    rs1_kernel_dim = attr_def(IntegerAttr[U64])
    rs2_channels = attr_def(IntegerAttr[U64])
    rs2_columns = attr_def(IntegerAttr[U64])
    rs2_rows = attr_def(IntegerAttr[U64])
    rs2_batches = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_conv_ws_config_2"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_conv_ws_config_3(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_3.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_conv_ws_config_3"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_left_padding = attr_def(IntegerAttr[U64])
    rs1_kernel_channels = attr_def(IntegerAttr[U64])
    rs1_kernel_columns = attr_def(IntegerAttr[U64])
    rs1_kernel_rows = attr_def(IntegerAttr[U64])
    rs2_input_columns = attr_def(IntegerAttr[U64])
    rs2_pool_left_padding = attr_def(IntegerAttr[U64])
    rs2_down_padding = attr_def(IntegerAttr[U64])
    rs2_up_padding = attr_def(IntegerAttr[U64])
    rs2_right_padding = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_conv_ws_config_3"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_conv_ws_config_4(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_4.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_conv_ws_config_4"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_kernel_dilation = attr_def(IntegerAttr[U64])
    rs1_pool_down_padding = attr_def(IntegerAttr[U64])
    rs1_pool_up_padding = attr_def(IntegerAttr[U64])
    rs1_pool_right_padding = attr_def(IntegerAttr[U64])
    rs1_output_rows = attr_def(IntegerAttr[U64])
    rs2_output_columns = attr_def(IntegerAttr[U64])
    rs2_output_stride = attr_def(IntegerAttr[U64])
    rs2_weight_stride = attr_def(IntegerAttr[U64])
    rs2_input_stride = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_conv_ws_config_4"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_conv_ws_config_5(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_5.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_conv_ws_config_5"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_weight_address = attr_def(IntegerAttr[U64])
    rs2_output_address = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_conv_ws_config_5"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_loop_conv_ws_config_6(IRDLOperation):
    "Forbidden to compilers by isa.LOOP_CONV_WS_CONFIG_6.compiler_use: LOOP_WS and LOOP_CONV_WS hand tiling, local addressing and command order to the accelerator's own loop unrollers, which then issue MVIN, PRELOAD, COMPUTE and MVOUT commands no compiler planned or checked. A compiler for this design issues those commands itself. The loop instructions and their configuration commands stay in the ISA so programs that use them can be recognized."
    name = "gemmini_isa.loop_conv_ws_config_6"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_bias_address = attr_def(IntegerAttr[U64])
    rs2_input_address = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["loop_conv_ws_config_6"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_flush(IRDLOperation):
    name = "gemmini_isa.flush"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_skip = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["flush"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_clkgate_en(IRDLOperation):
    name = "gemmini_isa.clkgate_en"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_enable = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["clkgate_en"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

@irdl_op_definition
class Inst_counter_op(IRDLOperation):
    name = "gemmini_isa.counter_op"
    word_rd = attr_def(IntegerAttr[U64])
    word_xs2 = attr_def(IntegerAttr[U64])
    word_xs1 = attr_def(IntegerAttr[U64])
    word_xd = attr_def(IntegerAttr[U64])
    word_rs1 = attr_def(IntegerAttr[U64])
    word_rs2 = attr_def(IntegerAttr[U64])
    rs1_reset_counters = attr_def(IntegerAttr[U64])
    rs1_reset_snapshot = attr_def(IntegerAttr[U64])
    rs1_snapshot = attr_def(IntegerAttr[U64])
    rs1_configure = attr_def(IntegerAttr[U64])
    rs1_index = attr_def(IntegerAttr[U64])
    rs1_event = attr_def(IntegerAttr[U64])
    rs1_external = attr_def(IntegerAttr[U64])
    def encoded(self):
        op = catalog["operations"]["counter_op"]
        values = {key: self.attributes[key].value.data for key in op["attributes"]}
        return encode_operation(catalog["instructions"], op, values)
    def verify_(self):
        try:
            self.encoded()
        except ValueError as error:
            raise VerifyException(str(error)) from error

Machine = Dialect("gemmini_isa", [Inst_config_execute, Inst_config_load, Inst_config_store, Inst_config_normalization, Inst_mvin2, Inst_mvin, Inst_mvin3, Inst_mvout, Inst_store_spad, Inst_compute_preloaded, Inst_compute_accumulate, Inst_preload, Inst_loop_ws, Inst_loop_ws_config_bounds, Inst_loop_ws_config_addrs_ab, Inst_loop_ws_config_addrs_dc, Inst_loop_ws_config_strides_ab, Inst_loop_ws_config_strides_dc, Inst_loop_ws_config_spad_ab, Inst_loop_ws_config_spad_c, Inst_loop_conv_ws, Inst_loop_conv_ws_config_1, Inst_loop_conv_ws_config_2, Inst_loop_conv_ws_config_3, Inst_loop_conv_ws_config_4, Inst_loop_conv_ws_config_5, Inst_loop_conv_ws_config_6, Inst_flush, Inst_clkgate_en, Inst_counter_op], [])
