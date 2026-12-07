### setup ###

# list required packages
packages<-c("brms", "performance") 
to_install<-packages[!(packages %in% installed.packages()[,"Package"])] 

# install packages if necessary
install.packages(to_install)

# load required packages
invisible(lapply(X=packages, FUN=library, character.only=TRUE)) 

# clear workspace
rm(list=ls())

### load and examine data ###

## main dataset (10 bins used in entropy calculations)

# read data
data<-read.csv("~/Dropbox/Sim_graphics_project/full_dataset.csv")
str(data) # 212 rows, 18 columns

# reorder columns for convenience
data<-data[,c("sample","cv_lengths","cv_distances", "sd_angles", "sd_pair_angles", "se_lengths", "se_distances", "se_angles", "se_pair_angles", "TDA_entropyh0", "spatial_cor", "spatial_cor_entropy", "AUPC", "AOPC", "n_crossings", "n_lines", "figure", "filename")]

# examine distributions of all predictor variables
par(mfrow=c(3,5))
for (i in 2:16){
	hist(data[,i], xlab=colnames(data)[i], main="")
}

# correlations between (scaled) predictor variables
plot(data[,2:16]) 
cormat<-cor(scale(data[,2:16]), method="spearman"); print(cormat)
median(cormat[lower.tri(cormat)])
range(cormat[lower.tri(cormat)])

cormat[15,] # correlations with n lines
median(cormat[15,])
range(cormat[15,1:14])

## alternate dataset with 5 bins

# read data
data_5bins<-read.csv("~/Dropbox/Sim_graphics_project/full_dataset_5bins.csv")
str(data_5bins) # 212 rows, 18 columns

# reorder columns for convenience
data_5bins<-data_5bins[,c("sample","cv_lengths","cv_distances", "sd_angles", "sd_pair_angles", "se_lengths", "se_distances", "se_angles", "se_pair_angles", "TDA_entropyh0", "spatial_cor", "spatial_cor_entropy", "AUPC", "AOPC", "n_crossings", "n_lines", "figure", "filename")]

# examine distributions of all predictor variables
par(mfrow=c(3,5))
for (i in 2:16){
	hist(data_5bins[,i], xlab=colnames(data_5bins)[i], main="")
}

# correlations between predictor variables
plot(data_5bins[,2:16]) 

## alternate dataset with 20 bins

# read data
data_20bins<-read.csv("~/Dropbox/Sim_graphics_project/full_dataset_20bins.csv")
str(data_20bins) # 212 rows, 18 columns

# reorder columns for convenience
data_20bins<-data_20bins[,c("sample","cv_lengths","cv_distances", "sd_angles", "sd_pair_angles", "se_lengths", "se_distances", "se_angles", "se_pair_angles", "TDA_entropyh0", "spatial_cor", "spatial_cor_entropy", "AUPC", "AOPC", "n_crossings", "n_lines", "figure", "filename")]

# examine distributions of all predictor variables
par(mfrow=c(3,5))
for (i in 2:16){
	hist(data_20bins[,i], xlab=colnames(data_20bins)[i], main="")
}

# correlations between (scaled) predictor variables
plot(data_20bins[,2:16]) 


### repeatability ###

# intra-observer reliability (n=30 randomly selected cases re-traced by SS)
SS2_data<-read.csv("~/Dropbox/Sim_graphics_project/SS_retraced_dataset.csv")
compare_SS_data<-merge(SS2_data, data, by="filename")
str(compare_SS_data)

cor(compare_SS_data$cv_lengths.x, compare_SS_data$cv_lengths.y, method="spearman")
cor(compare_SS_data$cv_distances.x, compare_SS_data$cv_distances.y, method="spearman")
cor(compare_SS_data$sd_angles.x, compare_SS_data$sd_angles.y, method="spearman")
cor(compare_SS_data$sd_pair_angles.x, compare_SS_data$sd_pair_angles.y, method="spearman")

cor(compare_SS_data$se_lengths.x, compare_SS_data$se_lengths.y, method="spearman")
cor(compare_SS_data$se_distances.x, compare_SS_data$se_distances.y, method="spearman")
cor(compare_SS_data$se_angles.x, compare_SS_data$se_angles.y, method="spearman")
cor(compare_SS_data$se_pair_angles.x, compare_SS_data$se_pair_angles.y, method="spearman")

cor(compare_SS_data$TDA_entropyh0.x, compare_SS_data$TDA_entropyh0.y, method="spearman")
cor(compare_SS_data$spatial_cor.x, compare_SS_data$spatial_cor.y, method="spearman")
cor(compare_SS_data$spatial_cor_entropy.x, compare_SS_data$spatial_cor_entropy.y, method="spearman")
cor(compare_SS_data$AUPC.x, compare_SS_data$AUPC.y, method="spearman")
cor(compare_SS_data$AOPC.x, compare_SS_data$AOPC.y, method="spearman")

cor(compare_SS_data$n_crossings.x, compare_SS_data$n_crossings.y, method="spearman")
cor(compare_SS_data$n_lines.x, compare_SS_data$n_lines.y, method="spearman")

# inter-observer reliability (same n=30 randomly selected cases re-traced by SE)
SE_data<-read.csv("~/Dropbox/Sim_graphics_project/SE_retraced_dataset.csv")
compare_SE_data<-merge(SE_data, data, by="filename")

cor(compare_SE_data$cv_lengths.x, compare_SE_data$cv_lengths.y, method="spearman")
cor(compare_SE_data$cv_distances.x, compare_SE_data$cv_distances.y, method="spearman")
cor(compare_SE_data$sd_angles.x, compare_SE_data$sd_angles.y, method="spearman")
cor(compare_SE_data$sd_pair_angles.x, compare_SE_data$sd_pair_angles.y, method="spearman")

cor(compare_SE_data$se_lengths.x, compare_SE_data$se_lengths.y, method="spearman")
cor(compare_SE_data$se_distances.x, compare_SE_data$se_distances.y, method="spearman")
cor(compare_SE_data$se_angles.x, compare_SE_data$se_angles.y, method="spearman")
cor(compare_SE_data$se_pair_angles.x, compare_SE_data$se_pair_angles.y, method="spearman")

cor(compare_SE_data$TDA_entropyh0.x, compare_SE_data$TDA_entropyh0.y, method="spearman")
cor(compare_SE_data$spatial_cor.x, compare_SE_data$spatial_cor.y, method="spearman")
cor(compare_SE_data$spatial_cor_entropy.x, compare_SE_data$spatial_cor_entropy.y, method="spearman")
cor(compare_SE_data$AUPC.x, compare_SE_data$AUPC.y, method="spearman")
cor(compare_SE_data$AOPC.x, compare_SE_data$AOPC.y, method="spearman")

cor(compare_SE_data$n_crossings.x, compare_SE_data$n_crossings.y, method="spearman")
cor(compare_SE_data$n_lines.x, compare_SE_data$n_lines.y, method="spearman")

# comparison with GPT markings (same n=30 randomly selected cases)
GPT_data<-read.csv("~/Dropbox/Sim_graphics_project/GPT_retraced_dataset.csv")
compare_GPT_data<-merge(GPT_data, data, by="filename")

cor(compare_GPT_data$cv_lengths.x, compare_GPT_data$cv_lengths.y, method="spearman")
cor(compare_GPT_data$cv_distances.x, compare_GPT_data$cv_distances.y, method="spearman")
cor(compare_GPT_data$sd_angles.x, compare_GPT_data$sd_angles.y, method="spearman")
cor(compare_GPT_data$sd_pair_angles.x, compare_GPT_data$sd_pair_angles.y, method="spearman")

cor(compare_GPT_data$se_lengths.x, compare_GPT_data$se_lengths.y, method="spearman")
cor(compare_GPT_data$se_distances.x, compare_GPT_data$se_distances.y, method="spearman")
cor(compare_GPT_data$se_angles.x, compare_GPT_data$se_angles.y, method="spearman")
cor(compare_GPT_data$se_pair_angles.x, compare_GPT_data$se_pair_angles.y, method="spearman")

cor(compare_GPT_data$TDA_entropyh0.x, compare_GPT_data$TDA_entropyh0.y, method="spearman")
cor(compare_GPT_data$spatial_cor.x, compare_GPT_data$spatial_cor.y, method="spearman")
cor(compare_GPT_data$spatial_cor_entropy.x, compare_GPT_data$spatial_cor_entropy.y, method="spearman")
cor(compare_GPT_data$AUPC.x, compare_GPT_data$AUPC.y, method="spearman")
cor(compare_GPT_data$AOPC.x, compare_GPT_data$AOPC.y, method="spearman")

cor(compare_GPT_data$n_crossings.x, compare_GPT_data$n_crossings.y, method="spearman")
cor(compare_GPT_data$n_lines.x, compare_GPT_data$n_lines.y, method="spearman")

# comparison of SB drawings to original photos (where possible, n=26)
SB_photo_data<-read.csv("~/Dropbox/Sim_graphics_project/SB_photos_retraced_dataset.csv")
str(SB_photo_data)

SB_photo_data$filename2<-NA # remove additional wording in SB photo file names to allow for merging with original data by filename
for (i in 1:length(SB_photo_data$filename2)){
	SB_photo_data$filename2[i]<-gsub(pattern="original_", replacement="", x=SB_photo_data$filename[i])
}

compare_SB_data<-merge(SB_photo_data, data, by.x="filename2", by.y="filename")

cor(compare_SB_data$cv_lengths.x, compare_SB_data$cv_lengths.y, method="spearman")
cor(compare_SB_data$cv_distances.x, compare_SB_data$cv_distances.y, method="spearman")
cor(compare_SB_data$sd_angles.x, compare_SB_data$sd_angles.y, method="spearman")
cor(compare_SB_data$sd_pair_angles.x, compare_SB_data$sd_pair_angles.y, method="spearman")

cor(compare_SB_data$se_lengths.x, compare_SB_data$se_lengths.y, method="spearman")
cor(compare_SB_data$se_distances.x, compare_SB_data$se_distances.y, method="spearman")
cor(compare_SB_data$se_angles.x, compare_SB_data$se_angles.y, method="spearman")
cor(compare_SB_data$se_pair_angles.x, compare_SB_data$se_pair_angles.y, method="spearman")

cor(compare_SB_data$TDA_entropyh0.x, compare_SB_data$TDA_entropyh0.y, method="spearman")
cor(compare_SB_data$spatial_cor.x, compare_SB_data$spatial_cor.y, method="spearman")
cor(compare_SB_data$spatial_cor_entropy.x, compare_SB_data$spatial_cor_entropy.y, method="spearman")
cor(compare_SB_data$AUPC.x, compare_SB_data$AUPC.y, method="spearman")
cor(compare_SB_data$AOPC.x, compare_SB_data$AOPC.y, method="spearman")

cor(compare_SB_data$n_crossings.x, compare_SB_data$n_crossings.y, method="spearman")
cor(compare_SB_data$n_lines.x, compare_SB_data$n_lines.y, method="spearman")

### principal components analysis ###

# create data for the PCA (scaled, removing length variables which are not meaningful for geology sample)
PCA_data<-as.data.frame(scale(data[,c("cv_distances", "sd_angles", "sd_pair_angles", "se_distances", "se_angles", "se_pair_angles", "TDA_entropyh0", "spatial_cor", "spatial_cor_entropy", "AUPC", "AOPC", "n_crossings", "n_lines")]))

# run and summarise the PCA
PCA_results<-princomp(PCA_data)
summary(PCA_results) 

# PCA biplot
PCA_data$sample<-data$sample # add sample variable back to PCA data
PCA_scores<-data.frame(PCA_results$scores) # extract PCA scores
merged_PCA_data<-cbind(PCA_data, PCA_scores) # merge scores with empirical data

par(mfrow=c(1,1))
plot(x=merged_PCA_data$Comp.1, y=merged_PCA_data$Comp.2, type = "n", xlab = "PC 1 (39%)", ylab = "PC 2 (16%)")

plot_groups<-c("intentional", "incidental", "geology", "random", "query")
plot_colours<-c("red", "blue", "cyan", "purple", "black")
plot_pch<-c(19,19,19,19,4)
names(plot_colours)<-plot_groups
names(plot_pch)<-plot_groups

for (i in 1:length(plot_groups)) {

  	group_data<-subset(merged_PCA_data, sample==plot_groups[i]) # select data for group i
  
  	points(x=group_data$Comp.1, y=group_data$Comp.2, pch=plot_pch[i], col=plot_colours[i])
  
  	group_hull<-chull(x=group_data$Comp.1, y=group_data$Comp.2) # create convex hull for group i

	group_hull <- c(group_hull, group_hull[1]) # close hull
	
	polygon(x=group_data$Comp.1[group_hull], y=group_data$Comp.2[group_hull], col=adjustcolor(plot_colours[i], alpha.f=0.2), border=NA)

}

legend("topright", legend=c("Intentional", "Incidental", "Geological", "Random", "Query"), col= plot_colours, pch=plot_pch) # add legend

query_labels<-c("Rising Star", "Les Pradelles", "Blombos Cave", "Trinil", "Kiik Koba", "Gorham") # add text labels for query cases
text(x=as.numeric(subset(merged_PCA_data, sample=="query")$Comp.1), y=as.numeric(subset(merged_PCA_data, sample=="query")$Comp.2)+0.2, labels= query_labels, cex=0.75, font=2)

# identify illustrative cases (with extreme values for PC 1/2)
merged_PCA_data$filename<-data$filename

merged_PCA_data[as.numeric(merged_PCA_data $Comp.1)==max(as.numeric(merged_PCA_data $Comp.1)),]$filename # "line_coords_S_46_.csv"
merged_PCA_data[as.numeric(merged_PCA_data $Comp.1)==min(as.numeric(merged_PCA_data $Comp.1)),]$filename # "line_coords_B_Pante18_Fig10_L42417_.csv"
merged_PCA_data[as.numeric(merged_PCA_data $Comp.2)==max(as.numeric(merged_PCA_data $Comp.2)),]$filename # "line_coords_B_Julien15_Fig6A_.csv"

# plot illustrative cases
S46_coords<-read.csv("~/Dropbox/Sim_graphics_project/Coords/line_coords_S_46_.csv")
plot(1:100, 1:100, axes=F, type="n", xlim=range(c(S46_coords$x1, S46_coords$x2)), ylim=range(c(S46_coords$y1, S46_coords$y2)), xlab="", ylab="")
segments(x0=S46_coords$x1, x1=S46_coords$x2, y0=S46_coords$y1, y1=S46_coords$y2, lwd=2, col="green")

### four level classification model ###

# reorder outcome var
data$sample<-factor(data$sample, levels=c("intentional", "incidental", "geology", "random", "query"))

# remove query group
data_ref<-data
data_ref <-droplevels(subset(data_ref, sample!="query"))

# scale data
data_scaled<-data_ref
data_scaled[,2:16]<-scale(data_ref[,2:16])

## prior predictive checks

# set weakly informative priors
priors <- c(set_prior("student_t(7,0,1.5)", class = "Intercept", dpar = c("muincidental", "mugeology", "murandom")),
  			set_prior("normal(0, 1)", class = "b", dpar = c("muincidental", "mugeology", "murandom")))

# run model drawing solely from the prior
four_level_model_ppc <- brm( 
  sample ~ cv_distances + sd_angles + sd_pair_angles + se_distances + se_angles + se_pair_angles + TDA_entropyh0 + spatial_cor + spatial_cor_entropy +  AUPC + AOPC + n_crossings + n_lines,
  data = data_scaled,
  family = categorical(),
  chains = 4,
  iter = 2000,
  warmup = 1000,
  prior = priors,
  seed = 123,
  sample_prior="only")

# check predicted proportion of each category against real proportion
four_level_model_ppc_pred<-posterior_predict(four_level_model_ppc) # get predicted classes
four_level_model_ppc_pred<-as.data.frame(four_level_model_ppc_pred) # convert to data frame

par(mfrow=c(1,4))
hist(apply(four_level_model_ppc_pred, 1, FUN=function(x){sum(x==1)/length(x)}), xlab="Proportion intentional", main="", xlim=c(0,1)) 
abline(v=sum(data_scaled$sample=="intentional")/length(data_scaled$sample), col="red", lty=2)

hist(apply(four_level_model_ppc_pred, 1, FUN=function(x){sum(x==2)/length(x)}), xlab="Proportion incidental", main="", xlim=c(0,1), breaks=20) 
abline(v=sum(data_scaled$sample=="incidental")/length(data_scaled$sample), col="red", lty=2)

hist(apply(four_level_model_ppc_pred, 1, FUN=function(x){sum(x==3)/length(x)}), xlab="Proportion geology", main="", xlim=c(0,1), breaks=20) 
abline(v=sum(data_scaled$sample=="geology")/length(data_scaled$sample), col="red", lty=2)

hist(apply(four_level_model_ppc_pred, 1, FUN=function(x){sum(x==4)/length(x)}), xlab="Proportion random", main="", xlim=c(0,1), breaks=20) 
abline(v=sum(data_scaled$sample=="random")/length(data_scaled$sample), col="red", lty=2)

# run model with weakly informative priors
four_level_model <- brm(
  sample ~ cv_distances + sd_angles + sd_pair_angles + se_distances + se_angles + se_pair_angles + TDA_entropyh0 + spatial_cor + spatial_cor_entropy +  AUPC + AOPC + n_crossings + n_lines,
  data = data_scaled,
  family = categorical(),
  chains = 4,
  iter = 2000,
  warmup = 1000,
  prior=priors,
  seed = 123
)

# summarise model output (using posterior medians rather than means)
summary(four_level_model, robust=TRUE)

# LOOCV (blocked by figure)
source("~/Dropbox/Sim_graphics_project/looCV_blocked_4level.R")
four_level_LOO_data<-looCV_blocked(model_data=data_scaled, original_data=droplevels(subset(data, sample!="query")), model=four_level_model, block="figure")

# confusion matrix
LOO_cm<-table(actual=data_scaled$sample, predicted=four_level_LOO_data$looCVclass); LOO_cm

# accuracy
LOO_accuracy<-sum(diag(LOO_cm))/sum(LOO_cm)*100; LOO_accuracy

# recall
LOO_recall <- diag(LOO_cm) / rowSums(LOO_cm)*100; LOO_recall

# precision
LOO_precision <- diag(LOO_cm) / colSums(LOO_cm)*100; LOO_precision

# apply model predictions to test cases
testdata <-subset(data, sample=="query")
traindata<-subset(data, sample!="query") #LEAVE UNSCALED

testdata[,2:16]<-scale(testdata[,2:16], center=apply(traindata[,2:16], 2, mean), scale=apply(traindata[,2:16], 2, sd)) # scale BY THE MEANS/SD OF THE TRAINING DATA BEFORE SCALING
testdata <-testdata[,2:16]

test_preds<-posterior_epred(four_level_model, newdata=testdata, allow_new_levels=TRUE)
test_posterior_medians <- apply(test_preds, MARGIN = c(2, 3), FUN = median)
cbind(c("Rising Star", "Les Pradelles", "Blombos Cave", "Trinil", "Kiik-Koba", "Gorham's Cave"), test_posterior_medians)

# figure plot: predicted probabilities of intentionality for query cases
str(test_preds) # 

par(mfrow=c(6,1))
par(mar=c(2,4,2,0))

hist(test_preds[,1,1], xlim=c(0,1), ylim=c(0,1000), col="grey", border="grey", main="Rising Star", breaks=30, xlab="Predicted probability", las=1) # test case one, sample group one
abline(v=median(test_preds[,1,1]), lty=2)
hist(test_preds[,2,1], xlim=c(0,1), ylim=c(0,1000), col="grey", border="grey", main="Les Pradelles", breaks=30, xlab="Predicted probability", las=1) # test case one, sample group one
abline(v=median(test_preds[,2,1]), lty=2)
hist(test_preds[,3,1], xlim=c(0,1), ylim=c(0,1000), col="grey", border="grey", main="Blombos Cave", breaks=30, xlab="Predicted probability", las=1) # test case one, sample group one
abline(v=median(test_preds[,3,1]), lty=2)
hist(test_preds[,4,1], xlim=c(0,1), ylim=c(0,1000), col="grey", border="grey", main="Trinil", breaks=30, xlab="Predicted probability", las=1) # test case one, sample group one
abline(v=median(test_preds[,4,1]), lty=2)
hist(test_preds[,5,1], xlim=c(0,1), ylim=c(0,1000), col="grey", border="grey", main="Kiik-Koba", breaks=30, xlab="Predicted probability", las=1) # test case one, sample group one
abline(v=median(test_preds[,5,1]), lty=2)
hist(test_preds[,6,1], xlim=c(0,1), ylim=c(0,1000), col="grey", border="grey", main="Gorham's Cave", breaks=30, xlab="Predicted probability", las=1) # test case one, sample group one
abline(v=median(test_preds[,6,1]), lty=2)

### repeat four level model with 5 bins ###

# reorder outcome var
data_5bins$sample<-factor(data_5bins$sample, levels=c("intentional", "incidental", "geology", "random", "query"))

# remove query group
data_5bins_ref<-data_5bins
data_5bins_ref<-droplevels(subset(data_5bins_ref, sample!="query"))

# scale data
data_5bins_scaled<-data_5bins_ref
data_5bins_scaled[,2:16]<-scale(data_5bins_ref[,2:16])

# run model 
four_level_model_5bins <- brm(
  sample ~ cv_distances + sd_angles + sd_pair_angles + se_distances + se_angles + se_pair_angles + TDA_entropyh0 + spatial_cor + spatial_cor_entropy +  AUPC + AOPC + n_crossings + n_lines,
  data = data_5bins_scaled,
  family = categorical(),
  chains = 4,
  iter = 2000,
  warmup = 1000,
  prior=priors,
  seed = 123
)

# summarise model output (using posterior medians rather than means)
summary(four_level_model_5bins, robust=TRUE)

# LOOCV (blocked by figure)
four_level_LOO_data_5bins<-looCV_blocked(model_data=data_5bins_scaled, original_data=droplevels(subset(data_5bins, sample!="query")), model= four_level_model_5bins, block="figure")

# confusion matrix
LOO_cm_5bins<-table(actual= data_5bins_scaled$sample, predicted= four_level_LOO_data_5bins$looCVclass); LOO_cm_5bins

# accuracy
LOO_accuracy_5bins<-sum(diag(LOO_cm_5bins))/sum(LOO_cm_5bins)*100; LOO_accuracy_5bins

### repeat four level model with 20 bins ###

# reorder outcome var
data_20bins$sample<-factor(data_20bins$sample, levels=c("intentional", "incidental", "geology", "random", "query"))

# remove query group
data_20bins_ref<-data_20bins
data_20bins_ref<-droplevels(subset(data_20bins_ref, sample!="query"))

# scale data
data_20bins_scaled<-data_20bins_ref
data_20bins_scaled[,2:16]<-scale(data_20bins_ref[,2:16])

# run model 
four_level_model_20bins <- brm(
  sample ~ cv_distances + sd_angles + sd_pair_angles + se_distances + se_angles + se_pair_angles + TDA_entropyh0 + spatial_cor + spatial_cor_entropy +  AUPC + AOPC + n_crossings + n_lines,
  data = data_20bins_scaled,
  family = categorical(),
  chains = 4,
  iter = 2000,
  warmup = 1000,
  prior=priors,
  seed = 123
)

# summarise model output (using posterior medians rather than means)
summary(four_level_model_20bins, robust=TRUE)

# LOOCV (blocked by figure)
four_level_LOO_data_20bins<-looCV_blocked(model_data=data_20bins_scaled, original_data=droplevels(subset(data_20bins, sample!="query")), model= four_level_model_20bins, block="figure")

# confusion matrix
LOO_cm_20bins<-table(actual= data_20bins_scaled$sample, predicted= four_level_LOO_data_20bins$looCVclass); LOO_cm_20bins

# accuracy
LOO_accuracy_20bins<-sum(diag(LOO_cm_20bins))/sum(LOO_cm_20bins)*100; LOO_accuracy_20bins


### two level classification models ###

## intentional vs. random
IR_data<-droplevels(subset(data, sample=="intentional" | sample=="random"))
str(IR_data) # 107 rows, 17 columns
table(IR_data$sample)
IR_data[,2:16]<-scale(IR_data[,2:16]) # scale predictors
IR_data$sample<-factor(IR_data$sample, levels=c("random", "intentional")) # set random to reference level

# run model
IR_model <- brm(
  sample ~ cv_lengths + cv_distances + sd_angles + sd_pair_angles + se_lengths + se_distances +  se_angles + se_pair_angles + TDA_entropyh0 + spatial_cor + spatial_cor_entropy +  AUPC + AOPC + n_crossings + n_lines,
  family = bernoulli(link="logit"),
  data = IR_data, 
  prior=c(set_prior("student_t(7,0,1.5)", class = "Intercept"), set_prior("normal(0,1)", class = "b")))
  
summary(IR_model, robust=TRUE) 

# plot estimates
IR_model_estimates<-as.data.frame(fixef(IR_model, summary=FALSE))

par(mfrow=c(1,1))
par(mar=c(5,10,5,5))

plot(y=15:1, x=apply(IR_model_estimates, 2, median)[2:16], xlim=c(-5,5), xlab="Estimates", pch=19, cex=1.5, col="slategray", yaxt="n", ylab="", main="Intentional vs. random")
axis(side=2, at=15:1, labels=c("Length CV", "Distance CV", "Angle SD", "Angle pair SD", "Length entropy", "Distance entropy", "Angle entropy", "Angle pair entropy", "TDA entropy H0", "Spatial correlation", "Spatial cor. entropy", "AUPC (regularity)", "AOPC (clustering)", "N crossings", "N lines"), las=1)

segments(x0 = apply(IR_model_estimates, 2, quantile, probs = 0.025)[2:16], y0 = 15:1 ,x1 = apply(IR_model_estimates, 2, quantile, probs = 0.975)[2:16], y1 = 15:1, lwd = 2, col="slategray")
colnames(IR_model_estimates)
abline(v=0, lty=2)

## intentional vs. geology
IG_data<-droplevels(subset(data, sample=="intentional" | sample=="geology"))
str(IG_data)
IG_data$sample<-factor(IG_data$sample, levels=c("geology", "intentional"))
table(IG_data$sample)
IG_data[,2:16]<-scale(IG_data[,2:16]) # standardise variance using mean scaling

# run model
IG_model <- brm(
  sample ~ cv_distances + sd_angles + sd_pair_angles + se_distances + se_angles +  se_pair_angles + TDA_entropyh0 + spatial_cor + spatial_cor_entropy +  AUPC + AOPC + n_crossings + n_lines,
  family = bernoulli(link="logit"),
  data = IG_data,
  prior=c(set_prior("student_t(7,0,1.5)", class = "Intercept"), set_prior("normal(0,1)", class = "b")))
  
summary(IG_model, robust=TRUE) 

# plot estimates
IG_model_estimates<-as.data.frame(fixef(IG_model, summary=FALSE))

par(mfrow=c(1,1))
par(mar=c(5,10,5,5))

plot(y=15:1, x=c(NA, apply(IG_model_estimates, 2, median)[2:4], NA, apply(IG_model_estimates, 2, median)[5:14]), xlim=c(-5,5), xlab="Estimates", pch=19, cex=1.5, col="slategray", yaxt="n", ylab="", main="Intentional vs. geological")
axis(side=2, at=15:1, labels=c("Length CV", "Distance CV", "Angle SD", "Angle pair SD", "Length entropy", "Distance entropy", "Angle entropy", "Angle pair entropy", "TDA entropy H0", "Spatial correlation", "Spatial cor. entropy", "AUPC (regularity)", "AOPC (clustering)", "N crossings", "N lines"), las=1)

segments(x0 = c(NA, apply(IG_model_estimates, 2, quantile, probs = 0.025)[2:4], NA, apply(IG_model_estimates, 2, quantile, probs = 0.025)[5:14]), y0 = 15:1 ,x1 = c(NA,  apply(IG_model_estimates, 2, quantile, probs = 0.975)[2:4], NA, apply(IG_model_estimates, 2, quantile, probs = 0.975)[5:14]), y1 = 15:1, lwd = 2, col="slategray")
abline(v=0, lty=2)

## intentional vs. incidental
IB_data<-droplevels(subset(data, sample=="intentional" | sample=="incidental"))
str(IB_data) # 113 rows, 16 columns
table(IB_data$sample)
IB_data[,2:16]<-scale(IB_data[,2:16]) # scale variables
IB_data$sample<-factor(IB_data$sample, levels=c("incidental", "intentional")) 

# full model
IB_model <- brm(
  sample ~ cv_lengths + cv_distances + sd_angles + sd_pair_angles +se_lengths + se_distances +  se_angles +  se_pair_angles + TDA_entropyh0 + spatial_cor + spatial_cor_entropy +  AUPC + AOPC + n_crossings + n_lines,
  family = bernoulli(link="logit"),
  data = IB_data, 
  prior=c(set_prior("student_t(7,0,1.5)", class = "Intercept"), set_prior("normal(0,1)", class = "b")))
  
summary(IB_model, robust=TRUE) 

# plot estimates
IB_model_estimates<-as.data.frame(fixef(IB_model, summary=FALSE))

par(mfrow=c(1,1))
par(mar=c(5,10,5,5))

plot(y=15:1, x=apply(IB_model_estimates, 2, median)[2:16], xlim=c(-5,5), xlab="Estimates", pch=19, cex=1.5, col="slategray", yaxt="n", ylab="", main="Intentional vs. incidental")
axis(side=2, at=15:1, labels=c("Length CV", "Distance CV", "Angle SD", "Angle pair SD", "Length entropy", "Distance entropy", "Angle entropy", "Angle pair entropy", "TDA entropy H0", "Spatial correlation", "Spatial cor. entropy", "AUPC (regularity)", "AOPC (clustering)", "N crossings", "N lines"), las=1)

segments(x0 = apply(IB_model_estimates, 2, quantile, probs = 0.025)[2:16], y0 = 15:1 ,x1 = apply(IB_model_estimates, 2, quantile, probs = 0.975)[2:16], y1 = 15:1, lwd = 2, col="slategray")
abline(v=0, lty=2)

### check for pseudoreplication in geology sample ###

# prepare data
geol_data<-subset(data, sample=="geology") # select geology sample
geol_data[,2:16]<-scale(geol_data[,2:16]) # scale continuous variables

# check N images per figure
table(geol_data$figure) 

# calculate ICCs https://library.virginia.edu/data/articles/understanding-icc
icc(brm(cv_distances ~ 1 + (1|figure), data = geol_data))
icc(brm(sd_angles ~ 1 + (1|figure), data = geol_data))
icc(brm(sd_pair_angles ~ 1 + (1|figure), data = geol_data))
icc(brm(se_distances ~ 1 + (1|figure), data = geol_data))
icc(brm(se_angles ~ 1 + (1|figure), data = geol_data))
icc(brm(se_pair_angles ~ 1 + (1|figure), data = geol_data))
icc(brm(TDA_entropyh0 ~ 1 + (1|figure), data = geol_data))
icc(brm(spatial_cor ~ 1 + (1|figure), data = geol_data))
icc(brm(spatial_cor_entropy ~ 1 + (1|figure), data = geol_data))
icc(brm(AUPC ~ 1 + (1|figure), data = geol_data))
icc(brm(AOPC ~ 1 + (1|figure), data = geol_data))
icc(brm(n_crossings ~ 1 + (1|figure), data = geol_data))
icc(brm(n_lines ~ 1 + (1|figure), data = geol_data))


# accounting for effects of n lines
icc(brm(cv_distances ~ n_lines + (1|figure), data = geol_data))
icc(brm(sd_angles ~ n_lines + (1|figure), data = geol_data))
icc(brm(sd_pair_angles ~ n_lines + (1|figure), data = geol_data))
icc(brm(se_distances ~ n_lines + (1|figure), data = geol_data))
icc(brm(se_angles ~ n_lines + (1|figure), data = geol_data))
icc(brm(se_pair_angles ~ n_lines + (1|figure), data = geol_data))
icc(brm(TDA_entropyh0 ~ n_lines + (1|figure), data = geol_data))
icc(brm(spatial_cor ~ n_lines + (1|figure), data = geol_data))
icc(brm(spatial_cor_entropy ~ n_lines + (1|figure), data = geol_data))
icc(brm(AUPC ~ n_lines + (1|figure), data = geol_data))
icc(brm(AOPC ~ n_lines + (1|figure), data = geol_data))
icc(brm(n_crossings ~ n_lines + (1|figure), data = geol_data))

