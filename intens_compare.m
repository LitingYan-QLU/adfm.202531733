%%%%%%%% camparing the intensity of pore in the 3D volume to ensure the CNTs existence%%%%%%
%%%%%%%% data：2025/12/15 ，Author：Ma Ke %%%%

%% comparing the overall intensity
intens_p = rec_p(labels_p);
intens_f = rec_f(labels_f);

h1 = histogram(intens_p,EdgeColor="none");
hold on;
h2 = histogram(intens_f,EdgeColor="none");
hold off
legend('without CNTs','with CNTs')
xlabel('intensity')
ylabel('counts')
title('comparing the overall intensity')
%% segment NPs(high)、C(mid)、pore(low),and backgroud from intensity
thres1 = [0.35,0.6]; thres2 = [0.3,0.6]; thres3 = [0.4,0.6];
thres = thres3;
mask_p_NP = rec_p> thres(2) & labels_p;
mask_p_C = rec_p> thres(1) & rec_p< thres(2) & labels_p ;
mask_p_p = rec_p< thres(1) & labels_p;
a = labels_p_bg & labels_p;
mask_p_bg = (labels_p_bg-a)>0;

diff_p = mean(rec_p(mask_p_p)) - mean(rec_p(mask_p_bg))
%% visualization
figure
h1 = histogram(rec_p(mask_p_NP),EdgeColor="none",BinWidth=0.01,Normalization="probability");  % NPs强度
hold on;

h2 = histogram(rec_p(mask_p_C),EdgeColor="none",BinWidth=0.01,Normalization="probability");   % 骨架C强度
h3 = histogram(rec_p(mask_p_p),EdgeColor="none",BinWidth=0.01,Normalization="probability");   % 孔内强度
h4 = histogram(rec_p(mask_p_bg),EdgeColor="none",BinWidth=0.01,Normalization="probability");          % 背景强度
hold off
legend('NPs','C','pore','bg')
xlabel('intensity')
ylabel('probabbility')
title('intensity distribution of different parts  without CNTs')

%% segment NPs(high)、C(mid)、pore(low),and backgroud from intensity
thres1 = [0.35,0.6]; thres2 = [0.3,0.6]; thres3 = [0.4,0.6];
thres = thres3;
mask_f_NP = rec_f> thres(2) & labels_f;
mask_f_C = rec_f> thres(1) & rec_f< thres(2) & labels_f ;
mask_f_p = rec_f< thres(1) & labels_f;

a = labels_f_bg & labels_f;
mask_f_bg = (labels_f_bg-a)>0;

diff_f = mean(rec_f(mask_f_p)) - mean(rec_f(mask_f_bg))

%% visualization

figure
h1 = histogram(rec_f(mask_f_NP),EdgeColor="none",BinWidth=0.01,Normalization="probability");  % NPs强度
hold on;

h2 = histogram(rec_f(mask_f_C),EdgeColor="none",BinWidth=0.01,Normalization="probability");   % 骨架C强度
h3 = histogram(rec_f(mask_f_p),EdgeColor="none",BinWidth=0.01,Normalization="probability");   % 孔内强度
h4 = histogram(rec_f(mask_f_bg),EdgeColor="none",BinWidth=0.01,Normalization="probability");          % 背景强度
hold off
legend('NPs','C','pore','bg')
xlabel('intensity')
ylabel('probabbility')
title('intensity distribution of different parts with CNTs')