hx=0;
px=0:.01:1;
for i=1:length(px)
q=1-px(i);
hx(i)=-px(i)*log2(px(i))-q*log2(q);
end
plot(px,hx);
grid on;
xlabel('Probability p(x)');
ylabel('Entropy H(x)');
