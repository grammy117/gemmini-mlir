"""Self-contained host numerical functions, also testable with a native compiler."""

ERF_RUNTIME = r'''
/* Kummer's positive series avoids cancellation near erf(x) = 1:
 * erf(x) = 2*x/sqrt(pi) * exp(-x*x) * sum((x*x)^n / (3/2)_n).
 * For |x| >= 4, binary32 erf rounds to +/-1. On the remaining interval
 * exp(-x*x) is computed on [-1/2, 0], followed by five squarings to undo
 * range reduction. All intermediate arithmetic is binary64.
 */
static float erf_float(float input) {
  if (input != input) return input;
  if (input >= 4.0f) return 1.0f;
  if (input <= -4.0f) return -1.0f;
  double x = input;
  double square = x * x;
  double reduced = -square * 0.03125;
  double term = 1.0, exponential = 1.0;
  for (int n = 1; n <= 18; ++n) {
    term *= reduced / (double)n;
    exponential += term;
  }
  for (int n = 0; n < 5; ++n) exponential *= exponential;
  double sum = 1.0;
  term = 1.0;
  for (int n = 1; n <= 80; ++n) {
    term *= square / ((double)n + 0.5);
    sum += term;
    if (term < sum * 1.0e-17) break;
  }
  return (float)(1.12837916709551257390 * x * exponential * sum);
}
'''
