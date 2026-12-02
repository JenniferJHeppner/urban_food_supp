
### Replication of Supplementary Manuscript Figures
# Figure S1: Yolk Hormone EIA Validation
# Figure S2: Nestling Plasma Corticosterone EIA Validation
# Figure S3: Egg volume, wet yolk mass, yolk corticosterone, yolk testosterone, 
  # and yolk thyroxine concentrations across the laying sequence

# Load Packages ----
library(ggplot2)
library(wesanderson)
library(RColorBrewer)
library(ggpubr)



# ----- Figure S1 -----

###########################################################
# Egg volume, wet yolk mass, Dilution-corrected yolk corticosterone, yolk testosterone, 
# and yolk thyroxine concentrations across the laying sequence

# Load "yolk_hormones.csv" 
# Hereon, data file is named "yolk_hormones"
yolk_hormones <- read.csv("Data/yolk_hormones.csv")

# Clean data
yolk_hormones$nest <- as.factor(yolk_hormones$nest)
yolk_hormones$site <- as.factor(yolk_hormones$site)
yolk_hormones$trt <- as.factor(yolk_hormones$trt)
yolk_hormones$layorder <- as.numeric(yolk_hormones$layorder)
yolk_hormones$cort_yolk <- as.numeric(yolk_hormones$cort_ng.g_yolk) # Mass-Normalized Yolk Corticosterone Concentration
yolk_hormones$test_yolk <- as.numeric(yolk_hormones$test_ng.g_yolk) # Mass-Normalized Yolk Testoerone Concentration
yolk_hormones$t4_yolk <- as.numeric(yolk_hormones$t4_ng.g_yolk) # Mass-Normalized Yolk Thyroxine Concentration

# Rename groups
levels(yolk_hormones$site)
levels(yolk_hormones$site) <- c("Natural", "Rural", "Urban")
levels(yolk_hormones$trt)
levels(yolk_hormones$trt) <- c("Control", "Food Treatment")

# Yolk Corticosterone
pal2 <- c("indianred4", "salmon")

yolk_cort <- ggplot(yolk_hormones, aes(x = layorder, y = cort_yolk, color = trt, group = trt, shape = trt)) +
  geom_jitter(aes(color=trt, shape = trt), size = 3, alpha = 0.7, position = position_jitterdodge(dodge.width = 0.5)) +
  geom_smooth(method = "lm", aes(colour = trt)) +
  facet_wrap(~site)+
  scale_y_continuous(name = 'Yolk Corticosterone (ng/g yolk)', breaks = c(2,3,4,5,6,7)) +
  scale_x_continuous(name = 'Layorder', breaks = c(1,2,3,4,5,6)) +
  labs(color = "Treatment") +
  scale_color_manual(values = pal2) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
yolk_cort

# Yolk Testosterone
pal3 <- wes_palettes$Cavalcanti1

yolk_test <- ggplot(yolk_hormones, aes(x = layorder, y = test_yolk, color = trt, group = trt, shape = trt)) +
  geom_jitter(aes(color=trt, shape = trt), size = 3, alpha = 0.7, position = position_jitterdodge(dodge.width = 0.5)) +
  geom_smooth(method = "lm", aes(colour = trt)) +
  facet_wrap(~site)+
  scale_y_continuous(name = 'Yolk Testosterone (ng/g yolk)', breaks = c(1,3,5,7,9,11,13,15)) +
  scale_x_continuous(name = 'Layorder', breaks = c(1,2,3,4,5,6)) +
  labs(color = "Treatment") +
  scale_color_manual(values = pal3[2:3]) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
yolk_test

# Yolk Thyroxine
pal4 <- c("steelblue", "lightsteelblue")

yolk_t4 <- ggplot(yolk_hormones, aes(x = layorder, y = t4_yolk, color = trt, group = trt, shape = trt)) +
  geom_jitter(aes(color=trt, shape = trt), size = 3, alpha = 0.8, position = position_jitterdodge(dodge.width = 0.5)) +
  geom_smooth(method = "lm", aes(colour = trt)) +
  facet_wrap(~site)+
  scale_y_continuous(name = 'Yolk Thyroxine (ng/g yolk)', breaks = c(0,1,2,3,4,5,6,7,8,9)) +
  scale_x_continuous(name = 'Layorder', breaks = c(1,2,3,4,5,6)) +
  labs(color = "Treatment") +
  scale_color_manual(values = pal4) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
yolk_t4


############ Egg Volume Across Lay order
# Load "Egg_Morphology" 
# Hereon, data file is named "egg_volume"
egg_volume <- read.csv("Data/Egg_Morphology.csv")
egg_volume <- subset(egg_volume, layorder < 7)

# Clean data
egg_volume$nest <- as.factor(egg_volume$nest)
egg_volume$site <- as.factor(egg_volume$site)
egg_volume$trt <- as.factor(egg_volume$trt)
egg_volume$layorder <- as.integer(egg_volume$layorder)
egg_volume$length <- as.numeric(egg_volume$length)
egg_volume$width <- as.numeric(egg_volume$width)
egg_volume$mass <- as.numeric(egg_volume$mass)

## Egg Volume Calculations
get_egg_volume <- function(mass, length, width){
  # get Kw - egg mass shape coefficient
  kw = mass / (length * width^2)
  # get Kv - egg volume shape coefficient
  kv = kw / 1.024
  # get volume
  vol = kv * length * width^2
  return(vol)
}
egg_volume$volume <- get_egg_volume(mass = egg_volume$mass, length = egg_volume$length, width = egg_volume$width)

# Rename groups
levels(egg_volume$site)
levels(egg_volume$site) <- c("Natural", "Rural", "Urban")
levels(egg_volume$trt)
levels(egg_volume$trt) <- c("Control", "Food")

pal5 <- c("#999999",  "#008176")

egg_vol <- ggplot(egg_volume, aes(x = layorder, y = volume, color = trt, group = trt, shape = trt)) +
  geom_jitter(aes(color=trt, shape = trt), size = 3, alpha = 0.7, position = position_jitterdodge(dodge.width = 0.5)) +
  geom_smooth(method = "lm", aes(colour = trt)) +
  facet_wrap(~site)+
  scale_y_continuous(name = 'Egg Volume', breaks =c(1.2,1.3,1.4,1.5,1.6,1.7)) +
  scale_x_continuous(name = 'Layorder', breaks = c(1,2,3,4,5,6)) +
  labs(color = "Treatment") +
  scale_color_manual(values = pal5) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
egg_vol



############ Yolk Mass Across Lay order
# Load "yolk_hormones.csv" 
# Hereon, data file is named "yolk_hormones"
yolk_hormones <- read.csv("Data/yolk_hormones.csv")

# Clean data
yolk_hormones$layorder <- as.integer(yolk_hormones$layorder)
yolk_hormones$yolk <- as.numeric(yolk_hormones$yolk)

yolk <- ggplot(yolk_hormones, aes(x = layorder, y = yolk, color = trt, group = trt, shape = trt)) +
  geom_jitter(aes(color=trt, shape = trt), size = 3, alpha = 0.7, position = position_jitterdodge(dodge.width = 0.5)) +
  geom_smooth(method = "lm", aes(colour = trt)) +
  facet_wrap(~site)+
  scale_y_continuous(name = 'Yolk Mass (g)', breaks = c(0.25, 0.3, 0.35)) +
  scale_x_continuous(name = 'Layorder', breaks = c(1,2,3,4,5,6)) +
  labs(color = "Treatment") +
  scale_color_manual(values = pal5) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
yolk


# Combining figures
library(ggpubr)

figure <- ggarrange(yolk_cort, yolk_test, yolk_t4, egg_vol, yolk,   
                    labels = c("A", "B", "C", "D", "E"),
                    ncol = 2, nrow = 3)
figure

ggsave("Supp_Figure_Across_Layorder.png", width = 400, height = 400, units = "mm")


          


# ----- Figure S2 -----

###########################################################
# Dilution-corrected reconstituted yolk corticosterone, testosterone, 
# and thyroxine concentrations 

# Load "yolk_hormones.csv" 
# Hereon, data file is named "yolk_hormones"
yolk_hormones <- read.csv("Data/yolk_hormones.csv")

# Clean data
yolk_hormones$nest <- as.factor(yolk_hormones$nest)
yolk_hormones$site <- as.factor(yolk_hormones$site)
yolk_hormones$trt <- as.factor(yolk_hormones$trt)
yolk_hormones$layorder <- as.numeric(yolk_hormones$layorder)
yolk_hormones$cort_dilution <- as.numeric(yolk_hormones$cort_ng.mL) # Dilution-Corrected Corticosterone Concentration
yolk_hormones$test_dilution <- as.numeric(yolk_hormones$test_ng.mL) # Dilution-Corrected Testosterone Concentration
yolk_hormones$t4_dilution <- as.numeric(yolk_hormones$t4_ng.mL) # Dilution-Corrected Thyroxine Concentration

# Rename groups
levels(yolk_hormones$site)
levels(yolk_hormones$site) <- c("Natural", "Rural", "Urban")
levels(yolk_hormones$trt)
levels(yolk_hormones$trt) <- c("Control", "Food Treatment")


# Visualize
# Dilution-Corrected Corticosterone Concentration across sites and treatment groups
pal2 <- c("indianred4", "salmon")
cort_dilution <- ggplot(data = yolk_hormones, aes(x = site, y = cort_dilution, group = trt, shape = trt)) +
  geom_jitter(aes(colour = trt, shape = trt), size = 4, alpha = 0.6, position = position_jitterdodge(dodge.width = 0.9)) +
  stat_summary(fun = mean, geom = "point", size = 6, position = position_dodge(width = 0.9),
               color = "black", alpha = 0.9) +
  stat_summary(fun.data = mean_cl_boot, geom = "errorbar", width = 0.1, linewidth = 1,
               color = "black", alpha = 0.9, position = position_dodge(width = 0.9)) +
  scale_y_continuous(name = 'Dilution-Corrected Corticosterone (ng/mL)', breaks = c(0.5,1,1.5)) +
  scale_x_discrete(name = 'Site') +
  labs(color = "Treatment") +
  scale_color_manual(values = pal2) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
cort_dilution


# Yolk Testosterone
# Dilution-Corrected Testosterone Concentration across sites and treatment groups
pal3 <- wes_palettes$Cavalcanti1
test_dilution <- ggplot(data = yolk_hormones, aes(x = site, y = test_dilution, group = trt, shape = trt)) +
  geom_jitter(aes(colour = trt, shape = trt), size = 4, alpha = 0.6, position = position_jitterdodge(dodge.width = 0.9)) +
  stat_summary(fun = mean, geom = "point", size = 6, position = position_dodge(width = 0.9),
               color = "black", alpha = 0.9) +
  stat_summary(fun.data = mean_cl_boot, geom = "errorbar", width = 0.1, linewidth = 1,
               color = "black", alpha = 0.9, position = position_dodge(width = 0.9)) +
  scale_y_continuous(name = 'Dilution-Corrected Testosterone (ng/mL)', breaks = c(2,4,6,8,10,12,14,16)) +
  scale_x_discrete(name = 'Site') +
  labs(color = "Treatment") +
  scale_color_manual(values = pal3[2:3]) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
test_dilution



# Yolk Thyroxine
# Dilution-Corrected Thyroxine Concentration across sites and treatment groups
pal4 <- c("steelblue", "lightsteelblue")
t4_dilution <- ggplot(data = yolk_hormones, aes(x = site, y = t4_dilution, group = trt, shape = trt)) +
  geom_jitter(aes(colour = trt, shape = trt), size = 4, alpha = 0.7, position = position_jitterdodge(dodge.width = 0.9)) +
  stat_summary(fun = mean, geom = "point", size = 6, position = position_dodge(width = 0.9),
               color = "black", alpha = 0.9) +
  stat_summary(fun.data = mean_cl_boot, geom = "errorbar", width = 0.1, linewidth = 1,
               color = "black", alpha = 0.9, position = position_dodge(width = 0.9)) +
  scale_y_continuous(name = 'Dilution-Corrected Thyroxine (ng/mL)', breaks = c(0,1,2,3,4,5,6,7,8,9)) +
  scale_x_discrete(name = 'Site') +
  labs(color = "Treatment") +
  scale_color_manual(values = pal4) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 15, face = "bold"),
    axis.title = element_text(size = 17, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
t4_dilution



# Combining figures
library(ggpubr)

figures2_yolk_dilution_conc <- ggarrange(cort_dilution, test_dilution, t4_dilution,   
                                         labels = c("A", "B", "C"),
                                         ncol = 2, nrow = 2)
figures2_yolk_dilution_conc

ggsave("Supp_Figure_Yolk_Dilu_Conc.png", width = 350, height = 350, units = "mm")





# ----- Figure S3 -----

###########################################################
# Nestling and Adult Body Condition

# Hereon, data file is named "dat"
chick_morph <- read.csv("Data/Nestling_Morphology.csv")

# Clean data
chick_morph$nest <- as.factor(chick_morph$nest) # unique nest ID
chick_morph$site <- as.factor(chick_morph$site) # codes for the 3 sites: "N" natural, "R" rural, "U" urban
chick_morph$trt <- as.factor(chick_morph$trt) # code for treatment groups: "C" control, "T" food supplemented
chick_morph$year <- as.factor(chick_morph$year) # year data was collected
chick_morph$date <- as.Date(chick_morph$date, "%m/%d/%y") # modify the format of the date of the year
chick_morph$julian <- yday(chick_morph$date) # create a new column for julian date
chick_morph$mass <- as.numeric(chick_morph$mass) # mass of individual the day blood was taken
chick_morph$tarsus <- as.numeric(chick_morph$tarsus) # tarsus length of individual the day blood was taken
chick_morph$wing <- as.numeric(chick_morph$wing) # wing length of individual the day blood was taken
chick_morph$ID <- as.integer(chick_morph$ID)

# Rename groups
levels(chick_morph$site)
levels(chick_morph$site) <- c("Natural", "Rural", "Urban")
levels(chick_morph$trt)
levels(chick_morph$trt) <- c("Control", "Food")


#### Calculate Body Condition with chick mass and tarsus ####
smi  = function (M, L, plot = TRUE, ...)
  
{
  if (plot) plot(log(M)~log(L), ...)
  {
    if (require(smatr)) {
      SMA = sma(log(M)~log(L))
      bSMA = coef(SMA)[2]}
    
    else {
      OLS = lm(log(M)~log(L))
      bOLS = coef(OLS)[2]
      r = cor.test(~log(M)+log(L), method = "pearson")$estimate
      
      #outliers = which(abs(rstandard(ols))>3)
      
      bSMA = bOLS/r }
  }
  
  L0 = median(L, na.rm = T)
  SMi = M*((L0/L)^bSMA)
  return(SMi)
}

# Body Condition all individuals at all ages
BCmetric <- smi(chick_morph$mass, chick_morph$tarsus)
chick_morph$bc <- BCmetric

# Visualize
chick_bc <- ggplot(chick_morph, aes(x = site, y = bc, colour = trt, group = trt)) +
  geom_jitter(size = 4, alpha = 0.7, position = position_jitterdodge(dodge.width = 0.9)) +
  stat_summary(fun = mean, geom = "point", size = 10, position = position_dodge(width = 0.9),
               color = "black", alpha = 0.8, shape = 18) +
  stat_summary(fun.data = mean_cl_boot, geom = "errorbar", width = 0.1, linewidth = 1,
               color = "black", alpha = 0.5, position = position_dodge(width = 0.9)) +
  scale_y_continuous(name = 'Nestling Body Condition', breaks = c(8,9,10,11,12)) +
  scale_x_discrete(name = 'Site') +
  labs(color = "Treatment") +
  scale_color_manual(values=c("#999999",  "#008176")) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 18, face = "bold"),
    axis.title = element_text(size = 20, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13),
    legend.position = "none")
chick_bc



############ Adult Body Condition
# Load "Adult_Morphology.csv" 
# Hereon, data file is named "dat"
adult_morph <- read.csv("Data/Adult_Morphology.csv")

# Clean data
adult_morph$nest <- as.factor(adult_morph$nest) # unique nest ID
adult_morph$site <- as.factor(adult_morph$site) # codes for the 3 sites: "N" natural, "R" rural, "U" urban
adult_morph$trt <- as.factor(adult_morph$trt) # code for treatment groups: "C" control, "T" food supplemented
adult_morph$sex <- as.factor(adult_morph$sex) # sex of adult: "F" female, "M" male
adult_morph$ID <- as.integer(adult_morph$ID) # individual USGS band ID code
adult_morph$year <- as.factor(adult_morph$year) # year data was collected
adult_morph$date <- as.Date(adult_morph$date, "%m/%d/%y") # modify the format of the date of the year
adult_morph$julian <- yday(adult_morph$date) # create a new column for julian date
adult_morph$mass <- as.numeric(adult_morph$mass) # mass of individual the day blood was taken
adult_morph$tarsus <- as.numeric(adult_morph$tarsus) # tarsus length of individual the day blood was taken
adult_morph$wing <- as.numeric(adult_morph$wing) # wing length of individual the day blood was taken

# Rename groups
levels(adult_morph$site)
levels(adult_morph$site) <- c("Natural", "Rural", "Urban")
levels(adult_morph$trt)
levels(adult_morph$trt) <- c("Control", "Food")
levels(adult_morph$sex)
levels(adult_morph$sex) <- c("Female", "Male")


#### Calculate Body Condition with chick mass and tarsus ####
smi  = function (M, L, plot = TRUE, ...)
  
{
  if (plot) plot(log(M)~log(L), ...)
  {
    if (require(smatr)) {
      SMA = sma(log(M)~log(L))
      bSMA = coef(SMA)[2]}
    
    else {
      OLS = lm(log(M)~log(L))
      bOLS = coef(OLS)[2]
      r = cor.test(~log(M)+log(L), method = "pearson")$estimate
      
      #outliers = which(abs(rstandard(ols))>3)
      
      bSMA = bOLS/r }
  }
  
  L0 = median(L, na.rm = T)
  SMi = M*((L0/L)^bSMA)
  return(SMi)
}

# Body Condition 
BCmetric <- smi(adult_morph$mass, adult_morph$tarsus)
adult_morph$bc <- BCmetric

# Visualize
adult_bc <- ggplot(data = adult_morph, aes(x = site, y = bc, colour = trt, group = trt)) +
  geom_jitter(size = 4, alpha = 0.7, position = position_jitterdodge(dodge.width = 0.9)) +
  stat_summary(fun = mean, geom = "point", size = 10, position = position_dodge(width = 0.9),
               color = "black", alpha = 0.8, shape = 18) +
  stat_summary(fun.data = mean_cl_boot, geom = "errorbar", width = 0.1, linewidth = 1,
               color = "black", alpha = 0.5, position = position_dodge(width = 0.9)) +
  #facet_wrap(~sex) +
  scale_y_continuous(name = 'Adult Body Condition', breaks = c(8, 9,10,11,12)) +
  scale_x_discrete(name = 'Site') +
  labs(color = "Treatment") +
  scale_color_manual(values=c("#999999",  "#008176")) +
  theme_classic() +
  theme(
    axis.text = element_text(size = 18, face = "bold"),
    axis.title = element_text(size = 20, colour = "black", face = "bold"),
    legend.title = element_text(size = 18,
                                colour="black",face = "bold",vjust = 1),
    legend.text = element_text(size=13))
adult_bc


# Combining figures for Figure S2
figureS3 <- ggarrange(chick_bc, adult_bc,  
                      labels = c("A", "B"),
                      ncol = 2, nrow = 1)
figureS3





# ----- Figure S4 -----

###########################################################
# Yolk Hormone EIA Validation
# Load "Yolk_Validations.csv" 
# Hereon, data file is named "yolkval"
yolkval <- read.csv("Data/Yolk_Validations.csv")

pal1 <- c("darkslategrey", "darkgoldenrod1") 

# Clean data
yolkval$Curves <- as.factor(yolkval$curves)
yolkval$standard <- as.factor(yolkval$standard)
yolkval$cort <- as.numeric(yolkval$cort)
yolkval$cort_bound <- as.numeric(yolkval$cort_bound)
yolkval$T <- as.numeric(yolkval$T)
yolkval$T_bound <- as.numeric(yolkval$T_bound)
yolkval$T4 <- as.numeric(yolkval$T4)
yolkval$T4_bound <- as.numeric(yolkval$T4_bound)

# Yolk Corticosterone
cort_val <- ggplot(yolkval, aes(x = cort, y = cort_bound, colour = Curves, group = Curves)) +
  geom_line(aes(linetype = Curves), linewidth = 2) +
  geom_point(size = 4) +
  scale_color_manual(values = pal1) +
  scale_x_continuous(trans='log10') +
  theme_classic() +
  labs(x="log(Cort)", y = "% bound") +
  theme(plot.title = element_text(hjust = 0.5)) +
  theme(plot.title = element_text(size = 20)) +
  theme(axis.title.x = element_text(size = 17)) +
  theme(axis.title.y = element_text(size = 17)) +
  theme(legend.position = c(0.84,0.85),
        legend.title = element_text(size = 15),
        legend.text = element_text(size = 13),
        axis.text = element_text(size = 15)) 
cort_val

# Yolk Testosterone
T_val <- ggplot(yolkval, aes(x = T, y = T_bound, colour = Curves, group = Curves)) +
  geom_line(aes(linetype = Curves), size = 2) +
  geom_point(size = 4) +
  scale_color_manual(values = pal1) +
  scale_x_continuous(trans='log10') +
  theme_classic() +
  labs(x="log(T)", y = "% bound") +
  theme(plot.title = element_text(hjust = 0.5)) +
  theme(plot.title = element_text(size = 20)) +
  theme(axis.title.x = element_text(size = 17)) +
  theme(axis.title.y = element_text(size = 17)) +
  theme(legend.position = "none",
        legend.title = element_text(size = 15),
        legend.text = element_text(size = 13),
        axis.text = element_text(size = 15)) 
T_val

# Yolk Thyroxine
T4_val <- ggplot(yolkval, aes(x = T4, y = T4_bound, colour = Curves, group = Curves)) +
  geom_line(aes(linetype = Curves), size = 2) +
  geom_point(size = 4) +
  scale_color_manual(values = pal1) +
  scale_x_continuous(trans='log10') +
  theme_classic() +
  labs(x="log(T4)", y = "% bound") +
  theme(plot.title = element_text(hjust = 0.5)) +
  theme(plot.title = element_text(size = 20)) +
  theme(axis.title.x = element_text(size = 17)) +
  theme(axis.title.y = element_text(size = 17)) +
  theme(legend.position = "none",
        legend.title = element_text(size = 15),
        legend.text = element_text(size = 13),
        axis.text = element_text(size = 15)) 
T4_val

# Combining figures for Figure S3
figureS4 <- ggarrange(cort_val, T_val, T4_val,  
                             labels = c("A", "B", "C"),
                             ncol = 1, nrow = 3)
figureS4





# ----- Figure S5 -----

###########################################################
# Nestling Plasma Validation Figure
# Load "Nestling_Plasma_Validation.csv" 
# Hereon, data file is named "plasmaval"
plamsaval <- read.csv("Data/Nestling_Plasma_Validation.csv")

# Clean data
plamsaval$Curves <- as.factor(plamsaval$curves)
plamsaval$cort <- as.numeric(plamsaval$cort)
plamsaval$bound <- as.numeric(plamsaval$bound)


plasma_cort_val <- ggplot(plamsaval, aes(x = cort, y = bound, colour = Curves, group = Curves)) +
  geom_line(aes(linetype = Curves), linewidth = 2) +
  geom_point(size = 4) +
  scale_color_manual(values = pal1) +
  scale_x_continuous(trans='log10') +
  theme_classic() +
  labs(x="log(Cort)", y = "% bound") +
  theme(plot.title = element_text(hjust = 0.5)) +
  theme(plot.title = element_text(size = 20)) +
  theme(axis.title.x = element_text(size = 17)) +
  theme(axis.title.y = element_text(size = 17)) +
  theme(legend.position = c(0.84,0.85),
        legend.title = element_text(size = 15),
        legend.text = element_text(size = 13),
        axis.text = element_text(size = 15)) 
plasma_cort_val





