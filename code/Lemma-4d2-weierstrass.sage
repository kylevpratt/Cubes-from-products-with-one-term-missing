# This is Sage code.

# Reset all the variables, just in case
reset()

# Define the number field K
K = NumberField(x^3-5,name='a')
a = K.gen()

# Set up all the variables we want to use
S.<X,Y,Z,x,y,u> = PolynomialRing(K)

# This curve is the one in the statement
# of Lemma 4.2.
# We want to put the curve in Weierstrass form.
curve = (a*x-y)*(x^2-x*y+y^2)-3*(2-a)*u^3

# Define the constants appearing in Lemma 4.2
C = 20*a^2-50*a+22
D = -41*a^2+59*a+19
rho = -17*a^2+25*a+17
sigma = a^2-3*a-23

# Define the Weierstrass equation
E = Y^2*Z+rho*Y*Z^2-X^3-sigma*Z^3

# Perform the change of variables
T = E(X=(-7*a^2-5*a+29)*u,
      Y=D*x+C*(y-a*x),
      Z=y-a*x)

# Check that E is the Weierstrass form of curve
T1 = (-2095*a^2+2197*a+2369)*curve
assert T == T1

# Check that the linear change of variables
# is invertible
assert (-7*a^2-5*a+29)*D != 0

# Check that the map phi recovers (x:y)
F = Y-C*Z
G = a*(Y-C*Z)+D*Z

assert F(Y=D*x+C*(y-a*x),Z=y-a*x) == D*x
assert G(Y=D*x+C*(y-a*x),Z=y-a*x) == D*y
