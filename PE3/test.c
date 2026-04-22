// test.c
// Covering variables, functions, structs, typedefs, scoping, initializers

int global_var = 100;
static float pi = 3.14;


int a = 10;

a = 20;

void main() {
    int x = 5;
    int y;
    
    {
        char z = 1; // Nested block (Scope 2)
    }

}

