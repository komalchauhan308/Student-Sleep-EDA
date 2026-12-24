# Introduction
# What is Exploratory Data Analysis (EDA) using R ?
# Exploratory Data Analysis (EDA) is the process of examining and 
# understanding a dataset by identifying patterns,trends,relationships,
# and unusual values.R is a programming language that provides useful 
# tools and packages for data cleaning ,statistical analysis ,and data
# visualization ,making it easier to explore and interpret data.

# About the Project
# This project focuses on analyzing student sleep patterns,screen time,
# lifestyle habits, and academic performance using R.The dataset contains
# 500 student records and 25 variables , including sleep duration,bedtime
# ,daily screen time ,device usage, caffeine consumption,physical activity,
# concentration difficulty ,class attendance ,and CGPA.
# 
# The objective is to explore the dataset, identify meaningful patterns 
# and relationships, and understand how students' daily habits are
# associated with their academic performance.



# Cleaning by Base R
#df <- read.csv("student_sleep_screen_time_academic_performance.csv")
#df

# Observation
# The dataset was successfully imported into R using read.csv().

# Top 6 Data
#head(df)

# Observation
# The first 6 rows were displayed to get an initial view of the dataset.

# Tail 6 Data
#tail(df)

# Observation
# The last 6 rows were displayed to check the ending records of the dataset.

# Structure
#str(df)

# Observation
# The dataset contains both numeric and character variables str() was
# used to check the data types of each column.

# Dimension
#dim(df)

# Observation
# The dataset contains 500 rows and 25 columns.

# Number of Rows
#nrow(df)

# Observation 
# The dataset contains 500 student records.

# Number of Columns
#ncol(df)

# Observation 
# The dataset contains 25 variables related to student habits and academics.

# Summary 
#summary(df)

# Observation
# summary() was used to view the statistical summary of numeric variables
# and the frequency of categorical variables.

# Column Names
#names(df)

# Observation
# All 25 column names were displayed to understand the available variables.

# Check Null Values
#colSums(is.na(df))

# Observation
# A total of 51 missing values were found in the dataset.

# Percent Null Values in every Column
#colMeans(is.na(df))*100

# Observation
# The percentage of missing values was calculated for each column.All 
# columns had less than 4% missing values.

# Fill Null values with 0
#df[is.na(df)] <- 0
#df

# Observation
# All the missing values were replaced with 0 to handle missing entries.

# Total Null Values
#sum(is.na(df))

# Observation
# No missing values remained after replacing them with 0.


# Check Duplicate Values
#sum(duplicated(df))

# Observation
# No duplicate records were found in the dataset.

# How to see duplicate values in the data
#df[duplicated(df),]

# Observation
# No duplicate rows were displayed because the dataset contained no
# duplicated records.

# How to remove duplicate values from the data
#df <- df[!duplicated(df),]
#df

# Observation
# Since no duplicate records were found,the dataset remained unchanged.

# Trim for Removing Spaces
#df[] <- lapply(df,function(x){
  #if(is.character(x)){
    #trimws(x)
 # } else{
    #x
  #}
#})
#df

# Observation
# trimws() was used to remove leading and trailing spaces from character columns.

# Check Unique in Major Category,Residence Type,and Primary Device
#unique(df$major_category)

# Observation
# Seven unique categories were found in the major_category column.

#unique(df$residence_type)

# Observation
# Four unique categories were found in the residence_type column.

#unique(df$primary_device)

# Observation
# Three unique categories were found in the primary_device column.

# Length of unique values
#length(unique(df$major_category))

# Observation
# The major_Category column contains 7 distinct categories.

#length(unique(df$residence_type))

# Observation
# The residence_type column contains 4 distinct categories.

#length(unique(df$primary_device))

# Observation
# The primary_type column contains 3 distinct categories.



## Cleaning by dplyr and tidyr

# Loan Libraries
library(dplyr)
library(tidyr)

# Import dataset 
df <- read.csv("student_sleep_screen_time_academic_performance.csv")
df



# Check Structure 
glimpse(df)

# Observation
# The dataset has 500 records and 25 variables, a mix of numbers and text.


# Check Duplicate Values
df%>%summarise(duplicaterows = sum(duplicated(across(everything()))))

# Observation
# A quick check showed no duplicate records.


# Check Missing Values
df%>%summarise(across(everything(),~sum(is.na(.))))

# Observation
# Missing values were identified in five columns : device_free_before_bed,
# sleep_quality_score,energy_level,concentration_difficulty, and cgpa.

# Fill Null Values with 0
df <- df%>%mutate(across(everything(),~replace_na(.x,0)))
df

# Total Null Values
df%>%summarise(Total_Na= sum(is.na(across(everything()))))

# Remove Extra Spaces
df <- df%>%mutate(across(where(is.character),trimws))

# Observation
# Leading and trailing spaces were removed from character.
# Columns to maintain consistency in the dataset.

# Standardize Gender Values
df <- df%>%mutate(gender = case_when(gender %in% c("M","male","Male") ~ "Male",
                                     gender %in% c("F","female","Female") ~
                                       "Female", TRUE ~ gender))

# Observation
# Inconsistent gender entries such as F,female,M,and male were
# standardized into consistent category names.

# Check Unique Gender Values
unique(df$gender)

# Observation
# Four standardized gender categories were identified: Female,Male,Non-binary,
# and Prefer not to say.

# Create Age Category
df <- df%>%mutate(age_category = case_when(age<20 ~"Teenager",
                                           age>=20 & age<25 ~"Young Adult",
                                           age>=25 & age<30 ~"Adult"
                                           ))

# Observation
# A new age_category column was created to group students into Teenager,
# Young Adult,and Adult categories.

# Check Unique Age Categories 
unique(df$age_category)

# Observation
# Three distinct age categories were created successfully.



## Questions
# q1 How many students are there in the dataset ?
nrow(df)
dim(df)[1]
df%>%count()

# Observation
# The dataset covers 500 students.

# q2 What are the different gender categories among students ?
unique(df$gender)

# Observation
# Students identify as Female,Male,Non-binary or Prefer not to say.


# q3 What are the different chronotypes ?
unique(df$chronotype)
df%>%distinct(chronotype)

# Observation
# There are three chronotypes: Early Bird ,Intermediate and Night Owl.


# q4 How many students belong to each gender category ?
df%>%count(gender)
table(df$gender)

prop.table(table(df$gender))*100

df%>%count(gender)%>%mutate(percentage= n/sum(n)*100)


# Observation
# The split is fairly balanced ,with 48.4% and 46.6% Male students.


# q5 What are the different Semester Types ?
unique(df$semester_type)
df%>%distinct(semester_type)


# Observation
# The data spans Spring, Summer ,and Fall semesters.


# q6 Which major category has the highest number of students ?
df%>%count(major_category)%>%arrange(desc(n))%>%slice(1)
df%>%count(major_category)%>%filter(n==max(n))

# Observation
# STEM leads by a wide margin with 162 students.


# q7 What is the average bedtime hour for each chronotype ?
df <- df%>%mutate(bed_adj = ifelse(avg_bedtime_hour<12,avg_bedtime_hour+24,avg_bedtime_hour))
df%>%group_by(chronotype)%>%summarise(average_bedtime=mean(bed_adj)%%24)

# Observation
# Bedtimes differ clearly: about 10:30 PM for Early Birds, 11:48 PM for Intermediate
# and 1:15 AM for Night Owls.


# q8 Which primary device is most popular among students ?
df%>%count(primary_device)%>%arrange(desc(n))%>%slice(1)
popular <- table(df$primary_device)
sort(popular,decreasing = TRUE)[1]

# Observation
# Smartphones are the favourite, used mainly by 271 students.


# q9 Which semester has the fewest students ?
df%>%count(semester_type)%>%arrange(n)%>%slice(1)
least <- table(df$semester_type)
sort(least)[1]


# Observation
# Summer is the quietest semester , with 74 students.

# q10 How many students belong to each age category ?
df%>%count(age_category)

# Observation
# Most students are Young Adults (305), while only 11 are Adults.

# q11 Which age category has the highest average daily screen time ?
df%>%group_by(age_category)%>%summarise(avg_screen_time = mean(
  daily_screen_time_hours,na.rm = TRUE))%>%arrange(desc(avg_screen_time))


# Observation
# Adults report the most screen time (6.65 hrs), though the group is small.

# q12 Which major category has the most students with a device-free routine before bed ?
yes <- df[df$device_free_before_bed=="Yes",]
max <- table(yes$major_category)
sort(max,decreasing=TRUE)

df%>%filter(device_free_before_bed=="Yes")%>%count(major_category,sort=TRUE)

# Observation
# STEM has the most device-free students (39) , helped by its larger size.

# q13 What is the average number of caffeinated drinks consumed per day ?
df%>%summarise(avg_caffeine_drinks= mean(caffeine_drinks_per_day,na.rm=TRUE))


# Observation
# On average , students have about 1.5 caffeinated drinks a day.



# q14 How many students do not consume caffeinated drinks ?
df%>%filter(caffeine_drinks_per_day==0)%>%summarise(total_students=n())

sum(df$caffeine_drinks_per_day==0,na.rm=TRUE)

# Observation
# 120 students avoid caffeine altogether.

# q15 What is the average CGPA of students ?
mean(df$cgpa[df$cgpa>0])
df%>%summarise(avg_cgpa = mean(cgpa[cgpa>0]))

# Observation
# The average CGPA is about 2.83, leaving out missing values.

# q16 What are the   maximum,minimum,and average weekend sleep delta hours for each gender ?
aggregate(weekend_sleep_delta_hours~gender,data=df,
          FUN = function(x){
            c(min_weekend_hours = min(x),
              max_weekend_hours = max(x),
              avg_weekend_hours = mean(x))
          })

df%>%group_by(gender)%>%summarise(min_weekend_hours =
                                    min(weekend_sleep_delta_hours),
                                  max_weekend_hours = 
                                    max(weekend_sleep_delta_hours),
                                  avg_weekend_hours = 
                                    mean(weekend_sleep_delta_hours))

# Observation
# Every gender group shows extra sleep on weekends , between 1.26 and 1.64 hours
# on average.   



# q17 How does class attendance vary across age categories ?
df%>%group_by(age_category)%>%summarise(avg_class_attendance = 
                                          mean(class_attendance_percent))
 
aggregate(class_attendance_percent~age_category,data=df,FUN = function(x){
  c(avg_class_attendance = mean(x))
})


# Observation
# Attendance is steady across age group , at roughly 78 to 79%.

# q18 How are students distributed across residence types ?
df%>%count(residence_type)%>%arrange(n)
table(df$residence_type)

# Observation
# Dormitories are the most common home (190),and homestays the least (24).


# q19 How many students have a Part-time job ?
df%>%count(has_part_time_job)
table(df$has_part_time_job)

# Observation
# About one in three students (33.8%) works part-time.    


# q20 Which age category and gender group exercise the most days per week ?
df%>%group_by(age_category,gender)%>%summarise(max_exercise_days =
                                                 max(exercise_days_per_week,
                                                     na.rm=TRUE))

df%>%group_by(age_category,gender)%>%summarise(max_exercise_days =
                                                 max(exercise_days_per_week,
                       na.rm=TRUE),.groups="drop")%>%filter(max_exercise_days
                                  == max(max_exercise_days))


# Observation
# Daily exercisers appear in several age and gender groups. 



# q21 How do average Weekly Study Hours compare across primary devices ?
df%>%group_by(primary_device)%>%summarise(avg_weekly_hours =
                                            mean(weekly_study_hours))


aggregate(weekly_study_hours~primary_device,data=df,FUN = function(x){
  c(avg_weekly_hours=mean(x))
})


# Observation
# Study hours barely change with the device used(about 16.5 a week).


# q22 Which semester has the highest average concentration difficulty ?
df%>%group_by(semester_type)%>%summarise(avg_concentrate_difficulty=
mean(concentration_difficulty[concentration_difficulty > 0]))%>%
slice_max(avg_concentrate_difficulty,n = 1)

aggregate(concentration_difficulty~semester_type,data=df,FUN=function(x){
  mean(x[x > 0])})%>%slice_max(concentration_difficulty,n = 1)

# Observation
# Fall students find it hardest to concentrate (average 5.14).


# q23 Which primary device users have the lowest average daily screen time  ?
df%>%group_by(primary_device)%>%summarise(avg_device_time = 
                mean(daily_screen_time_hours))%>%slice_min(avg_device_time,n=1)



# Observation
# Smartphone users spend the least time on screens (5.81 hrs a day).


# q24 How does the average energy level vary across ages ?
df%>%group_by(age)%>%summarise(avg_energy_level = mean(energy_level[energy_level>0]),
                               students =sum(energy_level>0))

# Observation
# Average energy level mostly stays between 5.4 and 6.3 for ages 17 to 24,
# with 22-year olds the highest (6.33). Ages 26 and 27 show 7.00, but they 
# have only 3 and 2 students , so this is too small to compare.   

# q25 Which major category has the highest average sleep quality score ?
df%>%group_by(major_category)%>%summarise(avg_sleep_score =
mean(sleep_quality_score[sleep_quality_score>0]),students=sum(sleep_quality_score>0))%>%
  arrange(desc(avg_sleep_score))


# Observation
# Arts students report the highest average sleep quality score(7.53),
# closely followed by Health Sciences (7.42) and Business (7.39).The gaps
# between majors are small,and Arts has only 32 responses.  



# q26 Which Chronotype has the lowest average pre-sleep screen time (in minutes) ?
df%>%group_by(chronotype)%>%summarise(avg_pre_sleep =
                mean(pre_sleep_screen_time_min))%>%slice_min(avg_pre_sleep)


# Observation
# Early Bird spend the least time on screens before bed(about 22 min).  


# q27 Which gender has the lowest average weekday sleep hours ?
df%>%group_by(gender)%>%summarise(avg_weekdays_sleep = 
        mean(avg_sleep_hours_weekday))%>%slice_min(avg_weekdays_sleep)


# Observation
# The "Prefer not to say" group sleeps least on weekdays (5.72 hrs),but it has only
# 12 students.


# q28 Which age category takes the most naps per week on average ?
df%>%group_by(age_category)%>%summarise(avg_naps = 
                      mean(naps_per_week))%>%arrange(desc(avg_naps))


# Observation
# Young Adults nap slightly more than others(1.49 naps a week).


# q29 Which gender has the most students with part-time jobs ?
df%>%group_by(gender)%>%summarise(total_part_time =
                      sum(has_part_time_job =="Yes"))%>%arrange(desc(total_part_time))


# Observation
# More male students (86) than Female students (74) work part-time.


# q30 Which major category has the fewest students with part-time jobs ?
df%>%group_by(major_category)%>%summarise(least_part_time =
  sum(has_part_time_job == "Yes"))%>%arrange(least_part_time)%>%slice(1)


# Observation
# Law has the fewest working students (9),  but it is also the smallest major.

# q31 Which major category has the most 5th-year students ?
df%>%group_by(major_category)%>%summarise(total_students = 
                      sum(year_of_study==5))%>%arrange(desc(total_students))


# Observation
# STEM has the most 5th-year students(33).


# q32 Which gender and major category combination has the most 5th-year students ?
df%>%group_by(gender,major_category)%>%summarise(total_students 
                                  = sum(year_of_study==5),.groups="drop")


# Observation
# Female STEM students form the largest 5th-year group(16).  

# q33 Which semester type has the lowest average CGPA ?
df%>%group_by(semester_type)%>%summarise(avg_min_cgpa = 
                                           mean(cgpa[cgpa>0]))%>%arrange(avg_min_cgpa)


# Observation
# Summer CGPA is lowest (2.80), though the gap is very small.


# q34 How does primary device usage vary across age categories ?
df%>%group_by(age_category,primary_device)%>%summarise(total_device_users =
                              n())%>%arrange(desc(total_device_users))


# Observation
# Smartphones lead overall,while Adults lean slightly towards laptops.  



# q35 Which chronotype has the highest average weekday sleep duration ?
df%>%group_by(chronotype)%>%summarise(avg_sleep_hours =
                   mean(avg_sleep_hours_weekday))%>%slice_max(avg_sleep_hours,n=1)

  

# Observation
# Early Birds gets the most weekday sleep (about 7.57 hrs).



## Visualisation 
library(ggplot2)


# ggplot2 is used to create graphs and visual representations to understand
# patterns,trends ,and relationships in the data.


# Q1 Distribution of students by gender.
gender <- table(df$gender)
barplot(gender,main = "Distribution of Students by Gender",
        xlab = "Gender",ylab = "Number of Students",
        col = c("#2878B5", "#20A39E", "#70C1B3", "#17365D"),
                border = NA,las=1)

ggplot(df,aes(x=gender,fill=gender))+geom_bar(width=0.7)+
  scale_fill_manual(values = c("Female" = "#2878B5",
                               "Male" = "#20A39E",
                               "Non-binary" = "#70C1B3",
                               "Prefer not to say"= "#17365D"))+
  labs(title = "Distribution of Students by Gender",
       x="Gender",y="Number of Students")+theme_minimal()+theme(plot.title=
          element_text(color= "#17365D",face="bold",size=15),
          axis.text=element_text(color= "#333333"),legend.position="none")

# Observation
# Female and Male students are almost equally represented. 


# Q2 Find the age category in which maximum number of students belong ?
age_cat <- table(df$age_category)
pie(age_cat,
    main = "Distribution of Students by Age Category",
    col = c("#17365D", "#2878B5", "#20A39E"),
    border = "white")


ggplot(df,aes(x="",fill=age_category))+geom_bar(width=1)+
  coord_polar("y")+scale_fill_manual(values =c("Teenager"="#17365D",
                                             "Young Adult"="#2878B5",
                                             "Adult" = "#20A39E"))+
  labs(title="Distribution of Students by Age Category",fill="Age Category")+
  theme_void()+theme(plot.title= element_text(color="#17365D",
                                               face="bold",
                                               size=15))
# Observation
# Young Adults clearly make up the biggest share.

# Q3 Distribution of Students Across Major Categories.  
major_count <- table(df$major_category)
barplot(major_count,main="Distribution of Students by Major Category",
        xlab ="Number of Students",col="#2878B5",
        border = NA,horiz=TRUE,las=1)

major_count <- df%>%count(major_category)
ggplot(major_count,aes(x=major_category,y=n))+geom_col(
  fill= "#2878B5",width=0.7)+coord_flip()+labs(title="Distribution
of Students by Major Category",x="Major Category",y="Number of Students")+
  theme_minimal()+theme(plot.title=element_text(color="#17365D",
                                               face="bold",size=15))


# Observation
# STEM stands out,while Law has the smallest presence.

# Q4 Average CGPA Across Different Semesters.
avg_cgpa <- df%>%group_by(semester_type )%>%summarise(avg_cgpa=
                              mean(cgpa[cgpa>0]))
ggplot(avg_cgpa,aes(x=semester_type,y=avg_cgpa))+geom_point(color="#2878B5",
    size=4)+labs(title="Average CGPA by Semester",x="Semester",
                 y="Average CGPA")+theme_minimal()+theme(
  plot.title=element_text(color="#17365D",face="bold",size=15),
  axis.text=element_text(color="#333333"))


# Observation
# CGPA stays nearly the same from one semester to another.

# Q5 Distribution of Primary Devices Across Age Categories.
device_age <- table(df$primary_device,df$age_category)
barplot(device_age,main="Primary Device Distribution by Age Category",
        xlab="Age Category",ylab="Number of Students",col=
c("#17365D", "#2878B5", "#20A39E"),border="white",legend.text=TRUE,ylim=c(0,450),
args.legend=list(x="topright",cex=0.7))


ggplot(df,aes(x=age_category,fill=primary_device))+geom_bar(width=0.7)+
scale_fill_manual(values=c("#17365D","#2878B5","#20A39E"))+
  labs(title="Primary Device Distribution by Age Category",x="Age Category",
  y="Number of Students",fill="Primary Device")+theme_minimal()+
  theme(plot.title=element_text(color="#17365D",face="bold",size=15),
        axis.text=element_text(color="#333333"))



# Observation
# Smartphones are popular across ages,and tablets are rarely the main device.


# Q6 Gender-wise Comparison of Sleep,Energy and Attendance.
avg_data <- df%>%group_by(gender)%>%summarise(avg_sleep=
mean(avg_sleep_hours_weekday),avg_energy=mean(energy_level[energy_level>0]),
avg_class_attendance = mean(class_attendance_percent))%>%pivot_longer(
  cols=-gender,names_to="metric",values_to="average"
)

ggplot(avg_data,aes(x=average,y=gender,fill=gender))+geom_col(width=0.7)+
  geom_text(aes(label=round(average,2)),hjust=-0.2,size=3.5)+
facet_wrap(~metric,scales="free_x",ncol=1)+scale_fill_manual(values=c("Female"="#17365D",
"Male"="#2878B5","Non-binary"="#20A39E","Prefer not to say"="#70C1B3"))+
labs(title = "Gender~wise 
Comparison of Sleep ,Energy and  Attendance",x="Average Value",y="Gender")+
theme_minimal()+theme(legend.position="none",plot.title=element_text(face="bold",
color="#17365D",size=14),strip.text=element_text(face="bold"),
axis.text=element_text(color="#333333"))




# Observation
# The chart puts sleep,energy,and attendance side by side for each gender.


# Q7 Distribution of Students by Residence Type.
residence <- table(df$residence_type)
pie(residence,main="Students by Residence Type",col=c("#17365D",
  "#2878B5", "#20A39E", "#70C1B3"),border="white")

ggplot(df,aes(x="",fill=residence_type))+geom_bar(width=1)+coord_polar("y")+
  scale_fill_manual(values=c("Dormitory" = "#17365D",
"Off-campus Apartment" = "#2878B5","With Family" = "#20A39E",
"Homestay" = "#70C1B3"))+labs(title="Distribution of Students
  by Residence Type",fill="Residence Type")+theme_void()+theme(
plot.title=element_text(color="#17365D",face="bold",size=15)
  )





# Observation
# Dormitory living is the most common ,and homestay the least.


# Q8 How does the average bedtime hour differ among students with different chronotypes ?
avg_bedtime <- aggregate(bed_adj~chronotype,data=df,FUN=mean)

barplot(avg_bedtime$bed_adj,names.arg=avg_bedtime$chronotype,
        main="Average Bedtime by Chronotype",xlab="chronotype",
        ylab="Average Bedtime Hour",col=c("#17365D", "#2878B5", "#20A39E"),
        border=NA,ylim=c(0,30))



ggplot(avg_bedtime,aes(x=chronotype,y=bed_adj,
        fill= chronotype))+geom_col(width=0.7)+geom_text(aes(label=
round(bed_adj,2)),vjust=-0.5,size=3.5)+scale_fill_manual(
  values=c("Early Bird" = "#17365D","Intermediate" = "#2878B5",
  "Night Owl" = "#20A39E"))+labs(title="Average Bedtime by Chronotype",
    x="Chronotype",y="Average Bedtime Hour")+theme_minimal()+
  theme(plot.title=element_text(color="#17365D",face="bold",size=15),
        legend.position="none")



# Observation
# The later the chronotype, the later the bedtime.
    
# Q9 Distribution of Class Attendance Percentages.
hist(df$class_attendance_percent,main="Distribution of Class Attendance",
  xlab="Class Attendance Percentage",ylab="Frequency",col=
    "#2878B5",border="white")


ggplot(df,aes(x=class_attendance_percent))+geom_histogram(fill=
 "#2878B5",color="white",bins=15)+labs(title="Distribution of
  Class Attendance",y="Frequency")+theme_minimal()+theme(
plot.title=element_text(color= "#17365D",face="bold",size=15)
    )

# Observation
# Most students attend between 65% and 90% of classes.

  
# Q10 How many students avoid using electronic devices before bedtime ?
device <- table(df$device_free_before_bed)

dotchart(device,main = "Device-Free Habits Before Bedtime",
         xlab = "Number of Students",pch=19,color="#2878B5")

  
device_data  <- df%>%count(device_free_before_bed)

ggplot(device_data,aes(x=n,y=device_free_before_bed))+
  geom_point(color="#2878B5",size=4)+geom_text(aes(label=n),
  hjust=-0.5,size=4)+scale_x_continuous(expand=expansion(mult
  =c(0,0.15)))+labs(title="Device-Free Habits Before Bedtime",
  x="Number of Students",y="Device-Free Before Bedtime")+
  theme_minimal()+theme(plot.title=element_text(color="#17365D",
        face="bold",size=15))

 
# Observation
# Using devices before bed is the norm; only about 123 students avoid it.


# Conclusion

- This analysis of 500 student records revealed several patterns in students'
 sleep,screen time ,lifestyle habits and academics.
 
- Young Adults form the largest age group (305 students),STEM is the most common
major category (162 students),and Smartphones are the most widely used primary 
device.Only about one in four students follow a device-free routine before
bed,showing that screen use before sleep is very common.

- Early Bird students had the highest average weekday sleep (about 7.57 hours)
and the lowest average pre-sleep screen time(about 22 minutes).Weekly Study
hours were almost the same across device types, while class attendance was
similar across age categories.


Overall,the project highlights how daily habits differ among student groups.
These findings are descriptive and do not prove that any habit directly affects
academic performance.

