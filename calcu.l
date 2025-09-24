%{
    
    #include<stdio.h>
    #include<stdlib.h>
    #include<string.h>

    char op = '\0';
    int n1 = 0;
    int n2 = 0;
    int flag = 0;
%}

%%

[0-9]+ {
    if (op =='\0'){
        n1 = atoi(yytext);
    }
    else{
        n2 = atoi(yytext);
    }

}

[\+\-\*/]   {op = yytext[0];}

[\n]    {
    int res = 0;
    switch(op){
        case '+': res = n1 + n2; break;
        case '-': res = n1 - n2; break;
        case '*': res = n1 * n2; break;
        case '/':
            if(n2 == 0){
                printf("Error! n2 can not be zero\n");
                flag = 1;
            }
            else{
                res = n1 / n2;
            }
            break;
        default:
            flag = 1;
            printf("Invalid operator!\n");
            break;
    }
    if (flag == 0){
        printf("Result is : %d\n", res);
    }
    // Reset for next calculation
    n1 = 0; n2 = 0; op = '\0'; flag = 0;
}

%%

int yywrap(void){
    return 1;
}
int main(){
    yylex();
    return 0;
}