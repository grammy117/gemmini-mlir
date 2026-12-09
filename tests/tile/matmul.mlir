module {
  func.func @matmul(%a: tensor<16x16xi8>, %w: tensor<16x16xi8>) -> tensor<16x16xi32> {
    %v = "gemmini_tile.matmul"(%a, %w) : (tensor<16x16xi8>, tensor<16x16xi8>) -> tensor<16x16xi32>
    func.return %v : tensor<16x16xi32>
  }
}
