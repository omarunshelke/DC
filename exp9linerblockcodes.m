%LinearBlockcoding
%clear all;
clear all;
clc;
n=input('ENter no of codes bits;');
k=input('ENter no of messages bits;');
lp=n-k;
p=input('ENter parity matrix:');
ik=eye (k);
disp('Linear Block codes:Encoding');
disp('Generator Matrix:');
g=cat(2,ik,p);
disp(g);
d=input('ENter  message to be coded:');
c1=mtimes(d,g);
disp('The codeword is;');
c=mod(c1,2);
disp(c);
disp('Linear block codes:Decoding');
r=input('ENter recieved bit:');
disp('Transpose of parity matrix :');
pt=p.';
ilp=eye(lp);
disp('Parity check matrix:');
h=cat(2,ik,p);
disp(h);
disp('Transpose parity check matrix:');
ht=h.';
disp(ht);
s1=mtimes(r,ht);
disp('syndrome matrix:');
s=mod(s1,2);
disp(s);
if(s==0)
disp('The recieved code is correct');
else
for i=1:n
m=xor(s,ht(i,:));
if(m==0)
row=i;
break;
end
end
r(1,row)=~r(1,row);
disp('Correct codeword is:');
disp('c=');
disp(r);
end;

