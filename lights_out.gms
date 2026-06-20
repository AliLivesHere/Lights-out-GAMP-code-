$title Lights Out 5x5

sets
i /1*5/
j /1*5/
;

alias(i,ii);
alias(j,jj);

scalar n /8/;
scalar seedval;
seedval = uniform(1,99999);
execseed = round(seedval);

parameter click(i,j);
parameter board(i,j);
parameter s(i,j);

click(i,j)=0;

scalar k;
scalar r1;
scalar r2;

for(k=1 to n,
r1 = ceil(uniform(0,1)*5);
r2 = ceil(uniform(0,1)*5);
loop((i,j)$(ord(i)=r1 and ord(j)=r2),
click(i,j)=click(i,j)+1;
);
);

click(i,j)=mod(click(i,j),2);

board(i,j)= click(i,j)
+sum(ii$(ord(ii)=ord(i)-1),click(ii,j))
+sum(ii$(ord(ii)=ord(i)+1),click(ii,j))
+sum(jj$(ord(jj)=ord(j)-1),click(i,jj))
+sum(jj$(ord(jj)=ord(j)+1),click(i,jj));

s(i,j)=mod(board(i,j),2);

display s;

binary variable x(i,j);
integer variable y(i,j);
y.up(i,j)=5;

free variable z;

equation eq1(i,j);
equation eq2;

eq2.. z=e=sum((i,j),x(i,j));

eq1(i,j).. s(i,j)+x(i,j)
+sum(ii$(ord(ii)=ord(i)-1),x(ii,j))
+sum(ii$(ord(ii)=ord(i)+1),x(ii,j))
+sum(jj$(ord(jj)=ord(j)-1),x(i,jj))
+sum(jj$(ord(jj)=ord(j)+1),x(i,jj))
=e=2*y(i,j);

model m1 /all/;

solve m1 using mip minimizing z;

parameter sol(i,j);
sol(i,j)=round(x.l(i,j));

display s;
display sol;
display z.l;
