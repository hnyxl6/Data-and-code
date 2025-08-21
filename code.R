
###########################
# Control Script Template
###########################

# general settings -----------------------
path <-"../BioinformaticPipeline_Env"
# If running the pipeline as standard (starting in the BioinformaticPipeline_Env directory) leave this unchanged. This designates the path to the working directory within which you have the following folders:
# BioinformaticPipeline - get this from github and then create your own control file from this template - don't modify anything else
# FASTQs -directory with your unmerged multiplexed raw FASTQ files, in a subdirectory named to match dataname argument
# ReferenceLibraries - directory with your taxonomic reference library formatted as i) IDTAXA classsifier and/or ii) BLAST database
# IntermediateOutputs - this directory will be populated by the pipeline as it runs, it will enable the pipeline to be run over multiple sessions as the output from each module is saved here.
# Results - this is where final results will be saved
dataPath<-NULL
# if NULL (default) then the fastqs will be found in the FASTQs directory of the BioinformaticPipeline_Env directory. Normally there is no reason to modify this.
# In the case of large datasets in external storage or research data stores on HPCs you can specify the path to the fastqs here. Note that all other components of the 
# pipeline will work as normal and all outputs will be written to the BioinformaticPipeline_Env/IntermediateOutputs and BioinformaticPipeline_Env/Results.
dataname="Example"
# this should be the name you associate with this set of fastqs,  the inout fastq folder should be labelled with this
# and all output and result files will be labelled with this name.
multithread=4
# number of threads to use on parallelised steps within the pipeline

# Cutadapt settings https://cutadapt.readthedocs.io/en/stable/ ------------------------
UseCutadapt=FALSE
# either TRUE or FALSE: determines whether cutadapt is run
FWD ="ACTG"
## your forward primer sequence
REV = "ACTG"
## your reverse primer sequence


# DADA2 settings https://benjjneb.github.io/dada2/index.html --------------------------
NumberOfRuns<-2
# Number of sequencing runs used to generate the data for this experiment, e.g. 1 or 2
truncLen=list(c(150,150), c(150,150))
# the lengths at which the sequences should be truncated (forward and reverse) for each run. If single-end or pre-merged 
# sequences are input only a single number is required for each entry in the list.
trimLeft=list(c(0,0), c(0,0))
# the # of bases to remove from the start of the sequences (forward and reverse) for each run. If single-end or pre-merged 
# sequences are input only a single number is required for each entry in the list.
maxN=0
# after truncation seqs with more than this number of Ns are discarded (DADA2 does not allow Ns so this must be kept to 0 if DADA2 outputs are desired)
maxEE=c(2,2)
# After truncation, reads with higher than ‘maxEE’ "expected errors"  
# will be discarded (forward and reverse). Expected errors are calculated from the nominal definition 
# of the quality score: EE = sum(10^(-Q/10)). If single-end or pre-merged 
# sequences are input only a single number is required.
truncQ=2
# Truncate reads at the first instance of a quality score less than or equal to ‘truncQ’. 
DesiredSequenceLengthRange=NULL
# sequence length range to keep enter as e.g. 360:270, if NULL all sequence lengths are kept. 
# Sequences that are much longer or shorter than expected
# may be the result of non-specific priming. This removal is analogous to “cutting a band” 
# in-silico to get amplicons of the targeted length. 
pool="pseudo"
# TRUE, FALSE, or pseudo. pseudo pooling approximates the effect of denoising with pooled samples, but with
# linearly increasing computational time (ca. doubled compared to no pooling)
MixedOrientation="FALSE"
# TRUE or FALSE. FALSE (default) means dada2 proceeds in the normal fashion. TRUE means that _RO and _FO 
# suffixes will be looked for in the sample names to enable samples containing reverse orientation (RO) sequences 
# to be reverse complemented and then merged into the matching sample containing the forward orientated sequences.
ReadType="Paired-end"
# default "Paired-end". Other options: "Single-read" and "Premerged". Premerged refers to paired-end data which has been merged prior to input into the pipeline.
# This is not recommended but in some historic datasets it is unavoidable. In this case DADA2's inflateErr(inflation=3) function is used to correct distortions
# to error rates introduced by premerging the paired-end reads.


# lulu settings1 https://github.com/tobiasgf/lulu -------------------------
MatchRate1=90 #as a %, default 84
# % matching bases to consider clustering OTUs if co-occurence seen. 
MinRelativeCo1 = 0.95 #as a decimal, default 0.95
#minimum_relative_cooccurence: minimum co-occurrence rate – i.e. the
# lower rate of occurrence of the potential error explained by
# co-occurrence with the potential parent for considering error
# state.
RatioType1 = "min" # options: "min" and "avg"
# sets whether a potential error must have lower
#  abundance than the parent in all samples ‘min’ (default), or
#  if an error just needs to have lower abundance on average
#  ‘avg’. Choosing lower abundance on average over globally
#  lower abundance will greatly increase the number of
#  designated errors. This option was introduced to make it
#  possible to account for non-sufficiently clustered
#  intraspecific variation, but is not generally recommended, as
#  it will also increase the potential of clustering
#  well-separated, but co-occuring, sequence similar species. 

# cluster settings https://github.com/torognes/vsearch https://github.com/torognes/swarm ---------------------------------------
linkage = "complete"
# either complete (vsearch) or single (swarm)
differences=1
# number of base differences at which swarm clustering will be performed (1=default)                               
SimilarityThreshold = 0.97
# %age similarity at which to cluster sequences as a decimal
threads=20
# number of threads available 

# lulu settings2 https://github.com/tobiasgf/lulu ---------------------------------------------
MatchRate2=90 #as a %, default 84
# % matching bases to consider clustering OTUs if co-occurence seen. 
MinRelativeCo2 = 0.95 #as a decimal, default 0.95
# minimum_relative_cooccurence: minimum co-occurrence rate – i.e. the
# lower rate of occurrence of the potential error explained by
# co-occurrence with the potential parent for considering error
# state.
RatioType2 = "min" # options: "min" and "avg"
# sets whether a potential error must have lower
#  abundance than the parent in all samples ‘min’ (default), or
#  if an error just needs to have lower abundance on average
#  ‘avg’. Choosing lower abundance on average over globally
#  lower abundance will greatly increase the number of
#  designated errors. This option was introduced to make it
#  possible to account for non-sufficiently clustered
#  intraspecific variation, but is not generally recommended, as
#  it will also increase the potential of clustering
#  well-separated, but co-occuring, sequence similar species. 

# IDTAXA settings https://www.bioconductor.org/packages/release/bioc/vignettes/DECIPHER/inst/doc/ClassifySequences.pdf ----------------------------
IDTAXA =TRUE
# whether to run IDTAXA assignment, TRUE or FALSE
desiredranks<-c("rootrank", "domain", "phylum", "class", "order", "family", "genus")
# determine this based on the training set you are using (accessible with trainingSet[[3]] once the trainingSet is loaded into R). If this trainingSet
# does not contain ranks then this is ignored, and it is assumed all reference sequences have an assignment at 
# all ranks. If this is not the case assignment will be unusable. If the trainingSet does contain ranks then only 
# the ranks specified here are reported, this enables easy comparison between assignments as all sequences receive the same number of taxxonomic ranks
# e.g. looking at class assignments for all sequences.
# some examples for widely used reference libraries:
# SILVA 18s
# desiredranks<-c("rootrank", "domain", "superkingdom", "kingdom", "subkingdom", "superphylum", "phylum", "subphylum", "infraphylum", "superclass", "class", "subclass", "infraclass", "superorder",  "order", "suborder", "superfamily", "family", "subfamily", "genus")
# PR2 18s
# desiredranks<-c("rootrank", "kingdom", "division", "phylum", "class", "order", "family", "genus")
# GTDB 16s
# desiredranks<-c("rootrank", "domain", "phylum", "class", "order", "family", "genus")
trainingSet= "GTDB_r207-mod_April2022.RData"
# IDTAXA classifier to use, should be the file name for your pretrained classifier. Note these commonly used pre-trained classifiers can be downloaded here:
# http://www2.decipher.codes/Downloads.html
SeqsToAssign ="ESVs"
# whether to make assignments to "ESVs", "OTUs", or "cOTUs". default of assigning to ESVs is recommended to make full use of multi-algorithm agreement.
threshold=40 
# %age confidence of assignment required to record assignment
# 30=low confidence, 40=moderate, 50 = high, 60= very high
parallel=FALSE
# whether idtaxa should be run in parallel using the number of cores specififed with the multithread argument.
# each core will classify 500 sequences at a time using parallel::mclapply. Setting this to TRUE is recommended 
# on an an HC with more than 10 cores. Note that this is a workaround as Idtaxa's inbuilt parallelisation seems
# unable to use more than around 10 cores.

# BLAST https://www.ncbi.nlm.nih.gov/books/NBK1734/ --------------------------------------
Blast= FALSE
# run blast or not, TRUE or FALSE
dbname= NULL 
# name of the blast db you wish to use, should be the directory name of your prebuilt blast database
assignmentThresholds=c(0, 0, 80, 85, 90, 95, 97)
# similarity thresholds at which blast assignments should be made. 
# read from highest rank to lowest rank. Requires a value for each rank in dataset.
Blastdesiredranks=c("Root", "Kingdom", "Phylum", "Class", "Order", "Family", "Genus", "Species")

install.packages("devtools")
library(devtools)
install.packages("seqinr")
library(seqinr)
install.packages("ShortRead")

# 先安装BiocManager（如果还没有）
if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

# 然后用BiocManager安装ShortRead
BiocManager::install("ShortRead")

library(ShortRead)
# run pipeline ------------------------------------------------------
source(file.path(path, "BioinformaticPipeline", "Pipeline", "Pipeline.R"))



####################################
# CUTADAPT>DADA2>LULU>CLUSTER(SWARM2/VSEARCH)>LULU>IDTAXA pipeline,  (CDLCLI_Pipeline)

# Functionalised modular pipeline. Each processing step is its own function which outputs the primary result and 
# secondary results of various outputs such as figures and tables detailing the processing step. The primary 
# result of each step is input to an SQL database, the secondary results are saved to a csv or pdf as appropriate.

# DO NOT adjust this pipeline for the purpose of analysing a single dataset. Adjustments here should instead reflect
# optimisation of the general pipeline. 

# To parameterise the pipeline for a specific dataset please create a new ControlScript.


# set CRAN mirror
r = getOption("repos")
r["CRAN"] = "http://cran.us.r-project.org"
options(repos = r)


# A set seed for replication
set.seed(0.1)

# B dependencies unavailable through conda (see environment.yml for full list) 
#install r packages unavailable through conda
devtools::install_github("tobiasgf/lulu")  
#load packages installed with conda
library(tidyverse)
library(gridExtra)
library(seqinr)
library(ShortRead)
library(Biostrings)
library(dada2)
library(lulu)
library(DECIPHER)
# Functions
function_files<-list.files(file.path(path, "BioinformaticPipeline", "Pipeline", "Functions"))
sapply(file.path(path, "BioinformaticPipeline", "Pipeline", "Functions",function_files),source)


# C identify where the pipeline should start
StartingStep<-IdentifyLastInputPresent(c("CutadaptOutput", "DadaOutput", "LuluOutput1","ClusterOutput", "LuluOutput2", "IdtaxaOutput", "BlastOutput"))

# check if dataPath is set (i.e. fastqs are stored externally), if it is not then default to standard path for pipeline
if (is.null(dataPath)) { dataPath<-path} 

# 1 Cutadapt
if (StartingStep <= 1) {
  # 1.0 process inputs
  # none required 
  
  # 1.1 Run Module
  CutadaptOutput<-RunCutadapt(
    FWD =FWD,  
    REV = REV, 
    multithread=TRUE,
    dataname=dataname,
    UseCutadapt=UseCutadapt)
  
  # 1.2 cache Output
  CacheOutput(CutadaptOutput)
}

# 2 DADA2
if (StartingStep<=2){
  # 2.0 process inputs
  # none required 
  
  # 2.1 Run Module
  DadaOutput<-RunDADA2(   
    truncLen=truncLen, 
    trimLeft=trimLeft, 
    maxN=maxN, 
    maxEE=maxEE, 
    truncQ=truncQ,
    DesiredSequenceLengthRange=DesiredSequenceLengthRange,
    dataname=dataname,
    multithread=multithread,
    pool=pool,
    MixedOrientation=MixedOrientation,
    NumberOfRuns=NumberOfRuns,
    ReadType=ReadType)
  
  # 2.2 cache Output
  CacheOutput(DadaOutput)
}

# 3 LULU1
if (StartingStep<=3){
  # 3.0 process inputs
  ConfirmInputsPresent("DadaOutput")
  OtuTableForLulu<-CreateOtuTableForLulu(Input=DadaOutput$SeqDataTable, clustering = "ESV")
  MatchListForLulu<-CreateMatchlistForLulu(Input=DadaOutput$SeqDataTable ,MatchRate1, clustering="ESV", multithread=multithread)
  
  # 3.1 Run Module
  LuluOutput1<-RunLULU(TableToMergeTo=DadaOutput$SeqDataTable, MatchRate=MatchRate1, MinRelativeCo=MinRelativeCo1, RatioType=RatioType1, clustering="ESV") # inputs are Otutable and matchlist created previously
  
  # 3.2 cache Output
  CacheOutput(LuluOutput1)
}

# 4 Clustering
if (StartingStep<=4){
  # 4.0 process inputs
  ConfirmInputsPresent("DadaOutput")
  ConfirmInputsPresent("LuluOutput1")
  
  # 4.1 Run Module in this case you have a choice between vsearch and swarm (algorithms which 
  # efficiently implement complete linkage clustering and single linkage clustering respectively.)
  ClusterOutput<-ClusterOTUs( 
    linkage=linkage, #either 'complete' (vsearch) or 'single' (swarm)
    differences=differences,
    threads=threads,
    TableToMergeTo=LuluOutput1,
    clustering="ESV",
    SimilarityThreshold=SimilarityThreshold,
    multithread=multithread)
  
  # 4.2 cache Output
  CacheOutput(ClusterOutput)
}

# 5 LULU2
if (StartingStep<=5){
  #5.0 process inputs
  ConfirmInputsPresent("DadaOutput")
  ConfirmInputsPresent("LuluOutput1")
  ConfirmInputsPresent("ClusterOutput")
  
  OtuTableForLulu<-CreateOtuTableForLulu(Input=ClusterOutput, clustering="OTU")
  MatchListForLulu<-CreateMatchlistForLulu(Input=ClusterOutput ,MatchRate2, clustering="OTU", multithread=multithread)
  
  # 5.1 Run Module
  LuluOutput2<-RunLULU(TableToMergeTo=ClusterOutput, MatchRate=MatchRate2, MinRelativeCo=MinRelativeCo2, RatioType=RatioType2, clustering="OTU") # inputs are Otutable and matchlist created previously
  
  # 5.2 cache Output
  CacheOutput(LuluOutput2)
}


# 6 IDTAXA
if (StartingStep<=6){
  # 6.0 process inputs
  ConfirmInputsPresent("DadaOutput")
  ConfirmInputsPresent("LuluOutput1")
  ConfirmInputsPresent("ClusterOutput")
  ConfirmInputsPresent("LuluOutput2")
  
  # 6.1 Run Module
  IdtaxaOutput<-RunIdtaxa(IDTAXA=IDTAXA, trainingSet=trainingSet, TableToMergeTo=LuluOutput2, SeqsToAssign=SeqsToAssign, threshold=threshold, parallel=parallel, multithread=multithread)
  
  # 6.2 cache Output
  CacheOutput(IdtaxaOutput)
}

#7 Run Blast
if (StartingStep<=7){
  #7.0 process inputs
  ConfirmInputsPresent("CutadaptOutput")
  ConfirmInputsPresent("DadaOutput")
  ConfirmInputsPresent("LuluOutput1")
  ConfirmInputsPresent("ClusterOutput")
  ConfirmInputsPresent("LuluOutput2")
  ConfirmInputsPresent("IdtaxaOutput")
  
  #7.1 run blast if desired
  if (Blast){
    BlastOutput<-RunBLAST(dbname=dbname, clustering="ESV", TableToMergeTo=IdtaxaOutput$SeqDataTable, assignmentThresholds=assignmentThresholds, Blastdesiredranks= Blastdesiredranks) 
  } else {
    BlastOutput<-NULL
  }
  
  # 7.2 cache Output
  CacheOutput(BlastOutput)
}

# 8 Creating final results from intermediate outputs

# process inputs
ConfirmInputsPresent("CutadaptOutput")
ConfirmInputsPresent("DadaOutput")
ConfirmInputsPresent("LuluOutput1")
ConfirmInputsPresent("ClusterOutput")
ConfirmInputsPresent("LuluOutput2")
ConfirmInputsPresent("IdtaxaOutput")
ConfirmInputsPresent("BlastOutput")

# 8.1 save sequences and clusters to results

# save dada plots            
glist <- lapply(DadaOutput$SecondaryOutputs$DadaPlots, ggplotGrob)
ggsave(file.path(path,"Results",paste0(dataname,"_DadaPlots.pdf")), marrangeGrob(glist, nrow = 1, ncol = 1))

# save dada and overall clustering tables
write.csv( CutadaptOutput$PrimerCountSamplesList, file=file.path(path,"Results",paste0(dataname,"_PrimerCounts.csv")) )
write.csv( CutadaptOutput$PrimerCountCutadaptedSamplesList, file=file.path(path,"Results",paste0(dataname,"_PrimerCountsAfterCutadapt.csv")) )
write.csv( DadaOutput$SecondaryOutputs$DadaTables, file=file.path(path,"Results",paste0(dataname,"_DadaTable.csv")) )
write.csv( DadaOutput$SecondaryOutputs$SeqLengthDist, file=file.path(path,"Results",paste0(dataname,"_DadaSeqLengthDistribution.csv")) )

WriteClusteringTable(FinalOutput=LuluOutput2, pipeline="DLSL")

if ( ! is.null(BlastOutput)) {
  saveRDS(BlastOutput$SeqDataTable, file=file.path(path, "Results", paste0(dataname,"_SeqDataTable.RDS")))
  write.csv(BlastOutput$SeqDataTable, file=file.path(path, "Results", paste0(dataname,"_SeqDataTable.csv")))
  write.csv( BlastOutput$FullBlastOutput, file=file.path(path,"Results",paste0(dataname,"_FullBlastOutput.csv")) )
  pdf(file = file.path(path, "Results", paste0(dataname, "_TaxaAssignment.pdf")))   # The directory you want to save the file in
  plot(IdtaxaOutput$PlotData)
  dev.off()
} else if ( ! is.null(IdtaxaOutput) ) {
  saveRDS(IdtaxaOutput$SeqDataTable, file=file.path(path, "Results", paste0(dataname,"_SeqDataTable.RDS")))
  write.csv(IdtaxaOutput$SeqDataTable, file=file.path(path, "Results", paste0(dataname,"_SeqDataTable.csv")))
  pdf(file = file.path(path, "Results", paste0(dataname, "_TaxaAssignment.pdf")))   # The directory you want to save the file in
  plot(IdtaxaOutput$PlotData)
  dev.off()
} else {
  saveRDS((LuluOutput2), file=file.path(path, "Results", paste0(dataname,"_SeqDataTable.RDS")))
  write.csv(LuluOutput2, file=file.path(path, "Results", paste0(dataname,"_SeqDataTable.csv")))
}





#Install all required packages
required_packages <- c(
  "phyloseq", "ggplot2", "vegan", "dplyr", "tidyr",
  "SimpleMetaPackage", "metagMisc", "purrr", "scales",
  "igraph", "hillR", "tibble"
)

BiocManager::repositories()
BiocManager::install(version = "release")
install.packages(setdiff(required_packages, rownames(installed.packages())))
remove.packages("phyloseq")

install.packages("BiocManager")
library(BiocManager)
BiocManager::install("phyloseq")


# Load Required Libraries
library(phyloseq)
library(ggplot2)
library(vegan)      # For ordination and PERMANOVA
library(dplyr)      # For data manipulation
library(tidyr)      # For reshaping data
library(SimpleMetaPackage)  # For converting pipeline output to Phyloseq object
library(metagMisc)
library(purrr)
library(scales)       # For percent_format
library(igraph)
library(hillR)
library(tibble)  # For rownames_to_column()

#convert SMP output to phyloseq object
ps<-SeqDataTable2Phyloseq(SeqDataTablePath= "Example_SeqDataTable.RDS" )

# Load the metadata CSV
metadata <- read.csv("current_metadata_5.csv", stringsAsFactors = FALSE)

#Ensure row names match sample IDs
rownames(metadata) <- metadata$SampleID  

#Remove reduncant SampleID column
metadata$SampleID <- NULL                

#Replace the current sam_data with the new metadata:
sample_data(ps) <- sample_data(metadata)

# Subset Data for Analysis
# Ensure `ps` is the full phyloseq object
# pick which subset to work on, add column in metadata to match project name for each sample

ps_project <- subset_samples(ps, project == "mesocosm")

#Transpose OTU Table
otu_table(ps_project) <- t(otu_table(ps_project))

# Prune samples associated with these bad OTUs
ps_clean <- ps_project %>%
  subset_taxa(order != "unclassified_Cyanobacteriia") %>% 
  subset_taxa(class != "unclassified_Cyanobacteria") %>%  
  subset_taxa(phylum != "unclassified_Bacteria") %>%
  subset_taxa(domain != "unclassified_Root") %>% 
  subset_taxa(domain != "Eukaryota") %>%
  subset_taxa(order != "Chloroplast") %>%
  subset_taxa(family != "Mitochondria")


# Verify the filtering
cat("Number of OTUs before filtering:", ntaxa(ps_project), "\n")
cat("Number of OTUs after filtering:", ntaxa(ps_clean), "\n")

# Convert phyloseq otu_table to a standard R matrix
otu_matrix <- as(otu_table(ps_clean), "matrix")  # Use explicit coercion

# Remove empty samples and OTUs
otu_matrix <- otu_matrix[rowSums(otu_matrix) > 0, colSums(otu_matrix) > 0]

#should print "numeric" or "integer" 
cat("Data type:", class(otu_matrix[1, 1]), "\n")

#IF DATA is numeric, force to integers
#otu_matrix <- round(otu_matrix)  # Only if appropriate for your data!

# Verify data type and values
#should be "numeric" or "integer"
cat("Data type:", class(otu_matrix[1, 1]), "\n")
cat("Non-integer values present:", any(otu_matrix != floor(otu_matrix)), "\n")

# After creating otu_matrix:

# Should show [samples] x [OTUs], e.g., 20 100
print(dim(otu_matrix))  

# Confirm taxonomic ranks
print(colnames(tax_table(ps_clean)))  

# Must be >0
cat("OTUs remaining:", ncol(otu_matrix), "\n")  

# Must be >0
cat("Samples remaining:", nrow(otu_matrix), "\n") 

# Auto-adjust step size to 10% of the smallest sample's reads
min_reads <- min(rowSums(otu_matrix))
step_size <- max(1, floor(min_reads / 10))

# Check 3: Ensure matrix orientation (samples = rows, OTUs = columns)
cat("Matrix dimensions (samples x OTUs):", dim(otu_matrix), "\n")

# Check 4: Remove empty OTUs (columns) and samples (rows)

# Remove OTUs with 0 total reads
otu_matrix <- otu_matrix[, colSums(otu_matrix) > 0]  

# Remove samples with 0 reads
otu_matrix <- otu_matrix[rowSums(otu_matrix) > 0, ]  

# Final validation
stopifnot(
  nrow(otu_matrix) > 0,    # At least 1 sample
  ncol(otu_matrix) > 0,    # At least 1 OTU
  all(otu_matrix >= 0)     # No negative counts
)

# Generate rarefaction curves with safety checks
tryCatch({
  RCurve <- rarecurve(
    otu_matrix,
    step = 500,
    tidy = FALSE,
    label = FALSE
  )
}, error = function(e) {
  message("Rarecurve failed with error: ", e$message)
  stop("Verify OTU table contains integer counts and proper orientation")
})

# Convert to tidy format with proper sample names
RCurve_tidy <- imap_dfr(RCurve, ~ {
  data.frame(
    Sample = rownames(otu_matrix)[.y],  # Use original sample names
    Reads = attr(.x, "Subsample"),
    OTUs = as.vector(.x),
    stringsAsFactors = FALSE
  )
})

ggplot(RCurve_tidy, aes(x = Reads, y = OTUs)) +
  geom_line(aes(group = Sample), alpha = 0.3, linewidth = 0.5) +
  geom_vline(xintercept = 1250, linetype = "dashed", color = "red") +
  labs(
    x = "Sequencing Depth",
    y = "Observed OTUs",
    title = "Rarefaction Curves",
    subtitle = paste(
      "Samples:", nrow(otu_matrix), 
      "| OTUs:", ncol(otu_matrix))
  ) +
  theme_minimal() +
  scale_x_continuous(labels = scales::comma) +
  scale_y_continuous(labels = scales::comma)


# Extract read counts per sample
seq_depths <- sample_sums(ps_clean)  # Get total reads per sample

# Convert to a data frame for ggplot2
depth_df <- data.frame(Sample = names(seq_depths), Reads = seq_depths)

#plot histogram of sequencing depths
ggplot(depth_df, aes(x = Reads)) +
  geom_histogram(binwidth = 100, fill = "blue", alpha = 0.5, color = "black") +
  geom_vline(xintercept = 750, linetype = "dashed", color = "red") +  # Current threshold
  geom_vline(xintercept = 1000, linetype = "dashed", color = "orange") +  # Alternative
  geom_vline(xintercept = 1250, linetype = "dashed", color = "green") +  # Alternative
  labs(title = "Distribution of Sequencing Depths",
       x = "Sequencing Depth (Total Reads per Sample)",
       y = "Number of Samples") +
  theme_minimal()

# Keep only samples that ALWAYS meet rarefaction threshold
ps_filtered <- prune_samples(
  sample_sums(ps_clean) >= 1250,  # Samples with ≥1250 reads
  ps_clean
)

# Verify retained samples
cat("Samples retained:", nsamples(ps_filtered))

# Rarefy the dataset to 1250 reads for 50 times to reduce randomness(adjust as needed)
ps_rarefied <- phyloseq_mult_raref(ps_filtered, SampSize = 1250, iter = 50)

# Define reference sample order
reference_order <- rownames(sample_data(ps_filtered))

# Alpha Diversity Analysis with MULTIPLE RAREFACTIONS
# ---------------------------------------------------------
# Calculate Shannon with alignment
all_shannon <- lapply(ps_rarefied, function(phy) {
  # Convert the OTU table to a matrix
  otu <- as(otu_table(phy), "matrix")
  
  # Check orientation: if taxa are rows, then samples are in columns and need to be transposed.
  if (taxa_are_rows(phy)) {
    otu <- t(otu)
  }
  
  # Now, assign sample names unconditionally.
  # This assumes that after the conditional transposition, the rows of 'otu' represent samples.
  rownames(otu) <- sample_names(phy)
  
  # Compute Shannon diversity
  shan <- vegan::diversity(otu, index = "shannon")
  
  # Reorder using match; if a sample is missing, this will produce NA
  shan_ordered <- shan[match(reference_order, names(shan))]
  
  return(shan_ordered)
})

# Verify order consistency
for (i in seq_along(all_shannon)) {
  if (!identical(names(all_shannon[[i]]), reference_order)) {
    cat("Mismatch in iteration:", i, "\n")
    print(names(all_shannon[[i]]))
    print(reference_order)
  }
}

# Assign averaged values
metadata_filtered <- data.frame(sample_data(ps_filtered))[reference_order, ]
metadata_filtered$Shannon <- rowMeans(do.call(cbind, all_shannon), na.rm = TRUE)

# Update the metadata of ps_filtered with the computed average Shannon values
sample_data(ps_filtered)$Shannon <- metadata_filtered$Shannon

# Extract metadata for further analysis using ps_filtered
metadata <- data.frame(sample_data(ps_filtered))

# Filter out any samples with missing Shannon values to avoid plotting warnings
metadata <- metadata[!is.na(metadata$Shannon), ]

#########test#####

# Print the reference order
print(reference_order)
# Print names from one rarefied iteration
print(names(all_shannon[[5]]))


#########test over #######

# Plot Shannon Diversity by Conditions
ggplot(metadata, aes(x = conditions, y = Shannon, fill = conditions)) +
  geom_boxplot(outlier.shape = NA, alpha = 0.7) +
  geom_jitter(aes(colour = conditions), size = 1.5, width = 0.2) +
  stat_summary(fun = mean, geom = "point", shape = 20, size = 3, colour = "red") +
  labs(
    title = "Shannon Diversity by Conditions",
    x = "Conditions",
    y = "Shannon Diversity"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# Perform ANOVA for Shannon Diversity by Conditions
anova_conditions <- aov(Shannon ~ conditions, data = metadata)
summary(anova_conditions)


# Plot Shannon Diversity by sampling_time
ggplot(metadata, aes(x = sampling_time, y = Shannon, fill = sampling_time)) +
  geom_boxplot(outlier.shape = NA, alpha = 0.7) +
  geom_jitter(aes(colour = sampling_time), size = 1.5, width = 0.2) +
  stat_summary(fun = mean, geom = "point", shape = 20, size = 3, colour = "red") +
  labs(
    title = "Shannon Diversity by sampling_time",
    x = "sampling_time ",
    y = "Shannon Diversity"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

# Perform ANOVA for Shannon Diversity by sampling time
anova_sampling_time <- aov(Shannon ~ sampling_time, data = metadata)
summary(anova_sampling_time)


# Perform statistical test (ANOVA) for Shannon Diversity
anova_shannon <- aov(Shannon ~ conditions * sampling_time, data = metadata)
summary(anova_shannon)

# Produce a single composite plot with facets for each temperature condition
p_faceted <- ggplot(metadata, aes(x = sampling_time, y = Shannon)) +
  geom_boxplot(aes(fill = sampling_time), outlier.shape = NA, alpha = 0.7) +
  geom_jitter(aes(colour = sampling_time), size = 1.5, width = 0.2) +
  stat_summary(fun = mean, geom = "point", shape = 20, size = 3, colour = "red") +
  labs(title = "Shannon Diversity Over Time by Temperature Condition",
       x = "Sampling Time",
       y = "Shannon Diversity") +
  facet_wrap(~ conditions, scales = "free_y") +
  theme_minimal() +
  theme(legend.position = "none")

print(p_faceted)

#Hill diversity analysis
# Lists to store Hill diversity values
all_hill_q0 <- list()
all_hill_q1 <- list()
all_hill_q2 <- list()

# Loop through rarefied phyloseq objects
for (i in seq_along(ps_rarefied)) {
  phy <- ps_rarefied[[i]]
  
  # Extract OTU table (ensure samples are rows)
  otu <- as(otu_table(phy), "matrix")
  if (taxa_are_rows(phy)) { otu <- t(otu) }
  
  # Compute Hill numbers
  hill_q0 <- hillR::hill_taxa(otu, q = 0)
  hill_q1 <- hillR::hill_taxa(otu, q = 1)
  hill_q2 <- hillR::hill_taxa(otu, q = 2)
  
  # Align order with reference
  all_shannon[[i]] <- vegan::diversity(otu, "shannon")[reference_order]
  all_hill_q0[[i]] <- hill_q0[reference_order]
  all_hill_q1[[i]] <- hill_q1[reference_order]
  all_hill_q2[[i]] <- hill_q2[reference_order]
}

# Calculate averages
metadata_filtered$Shannon <- rowMeans(do.call(cbind, all_shannon), na.rm = TRUE)
metadata_filtered$Hill_q0 <- rowMeans(do.call(cbind, all_hill_q0), na.rm = TRUE)
metadata_filtered$Hill_q1 <- rowMeans(do.call(cbind, all_hill_q1), na.rm = TRUE)
metadata_filtered$Hill_q2 <- rowMeans(do.call(cbind, all_hill_q2), na.rm = TRUE)

# Update phyloseq object
sample_data(ps_filtered)$Shannon <- metadata_filtered$Shannon
sample_data(ps_filtered)$Hill_q0 <- metadata_filtered$Hill_q0
sample_data(ps_filtered)$Hill_q1 <- metadata_filtered$Hill_q1
sample_data(ps_filtered)$Hill_q2 <- metadata_filtered$Hill_q2

# Convert metadata to long format for Hill numbers
hill_long <- metadata_filtered %>%
  pivot_longer(
    cols = c(Shannon, Hill_q0, Hill_q1, Hill_q2),
    names_to = "Metric",
    values_to = "Value"
  ) %>%
  mutate(Metric = factor(Metric, 
                         levels = c("Hill_q0", "Hill_q1", "Hill_q2", "Shannon"),
                         labels = c("Hill q=0 (Richness)", "Hill q=1 (Shannon)", 
                                    "Hill q=2 (Simpson)", "Shannon Diversity"))
  )

# Plot Hill diversity by conditions
ggplot(hill_long, aes(x = conditions, y = Value, fill = conditions)) +
  geom_boxplot(outlier.shape = NA, alpha = 0.7) +
  geom_jitter(aes(color = conditions), width = 0.2, size = 1.5) +
  facet_wrap(~Metric, scales = "free_y", ncol = 2) +
  labs(title = "Alpha Diversity by Experimental Conditions",
       x = "", y = "Diversity Value") +
  theme_minimal() +
  theme(legend.position = "none")

# Perform ANOVA for all metrics
anova_results <- list(
  Hill_q0 = aov(Hill_q0 ~ conditions * sampling_time, data = metadata_filtered),
  Hill_q1 = aov(Hill_q1 ~ conditions * sampling_time, data = metadata_filtered),
  Hill_q2 = aov(Hill_q2 ~ conditions * sampling_time, data = metadata_filtered),
  Shannon = aov(Shannon ~ conditions * sampling_time, data = metadata_filtered)
)

# Print summary
lapply(anova_results, function(x) summary(x))

# Hill diversity on each condition - but now each condition is split to the different sampling times

# ======================================================================
# STRATIFIED HILL DIVERSITY ANALYSIS BY CONDITION AND SAMPLING TIME
# ======================================================================

# 1. Prepare Metadata with Hill Numbers
metadata_stratified <- data.frame(sample_data(ps_filtered)) %>%
  dplyr::select(
    conditions,         # Replace with your actual metadata column name for experimental conditions
    sampling_time,      # Replace with your actual time column name
    Hill_q0, 
    Hill_q1, 
    Hill_q2
  ) %>%
  tibble::rownames_to_column("SampleID") %>%  # Add SampleID from row names
  tidyr::drop_na()  # Remove samples with missing data

# 2. Calculate Mean and SE for Hill Numbers by Condition & Time
hill_stratified <- metadata_stratified %>%
  group_by(conditions, sampling_time) %>%
  summarise(
    Hill_q0_mean = mean(Hill_q0, na.rm = TRUE),
    Hill_q1_mean = mean(Hill_q1, na.rm = TRUE),
    Hill_q2_mean = mean(Hill_q2, na.rm = TRUE),
    Hill_q0_se = sd(Hill_q0, na.rm = TRUE) / sqrt(n()),
    Hill_q1_se = sd(Hill_q1, na.rm = TRUE) / sqrt(n()),
    Hill_q2_se = sd(Hill_q2, na.rm = TRUE) / sqrt(n()),
    .groups = "drop"
  )

# 3. Plot Hill Diversity Over Time for Each Condition 
# ---------------------------------------------------------

# First, rename columns to simplify splitting
hill_stratified_renamed <- hill_stratified %>%
  rename_with(~ gsub("Hill_", "", .x), -c(conditions, sampling_time))

# Now pivot and plot
hill_plot <- hill_stratified_renamed %>%
  pivot_longer(
    cols = -c(conditions, sampling_time),
    names_to = c("Metric", ".value"),
    names_sep = "_"
  ) %>%
  mutate(
    Metric = factor(Metric,
                    levels = c("q0", "q1", "q2"),
                    labels = c("Hill q=0 (Richness)", "Hill q=1 (Shannon)", "Hill q=2 (Simpson)")
    )
  ) %>%
  ggplot(aes(x = sampling_time, y = mean, group = conditions, color = conditions)) +
  geom_line(linewidth = 1) +
  geom_point(size = 3) +
  geom_errorbar(aes(ymin = mean - se, ymax = mean + se), width = 0.2) +
  facet_grid(Metric ~ conditions, scales = "free_y") +
  labs(
    title = "Hill Diversity by Condition Across Sampling Times",
    x = "Sampling Time",
    y = "Effective Number of Species",
    color = "Condition"
  ) +
  theme_bw() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.background = element_blank()
  )

print(hill_plot)

# 4. Statistical Tests for Each Condition
hill_stats <- list()

for (cond in unique(metadata_stratified$conditions)) {
  # Subset data for current condition
  cond_data <- filter(metadata_stratified, conditions == cond)
  
  # ANOVA + Tukey HSD for each Hill metric
  stats_cond <- list(
    Hill_q0 = aov(Hill_q0 ~ sampling_time, data = cond_data) %>% TukeyHSD(),
    Hill_q1 = aov(Hill_q1 ~ sampling_time, data = cond_data) %>% TukeyHSD(),
    Hill_q2 = aov(Hill_q2 ~ sampling_time, data = cond_data) %>% TukeyHSD()
  )
  
  hill_stats[[cond]] <- stats_cond
}

# View results for 0C condition (example)
print(hill_stats[["0C"]])

### plot the Hill diversity stats ##

# ======================================================================
# VISUALIZE SIGNIFICANT HILL DIVERSITY DIFFERENCES ACROSS ALL CONDITIONS
# ======================================================================


# 1. Extract Significant Results
extract_significant <- function(hill_stats, alpha = 0.05) {
  # Initialize empty list to store results
  sig_results <- list()
  
  # Check input validity
  if (is.null(hill_stats)) stop("hill_stats is NULL. Run statistical tests first.")
  if (!is.list(hill_stats)) stop("hill_stats must be a list of condition results.")
  
  # Iterate through all conditions
  for (cond in names(hill_stats)) {
    # Check if condition exists
    if (is.null(hill_stats[[cond]])) {
      warning(paste("Condition", cond, "not found in hill_stats. Skipping."))
      next
    }
    
    # Iterate through Hill metrics
    for (metric in c("Hill_q0", "Hill_q1", "Hill_q2")) {
      # Check if metric exists for current condition
      if (!metric %in% names(hill_stats[[cond]])) {
        warning(paste("Metric", metric, "missing in condition", cond, ". Skipping."))
        next
      }
      
      # Extract Tukey HSD results safely
      tukey_res <- tryCatch(
        {
          hill_stats[[cond]][[metric]]$sampling_time
        },
        error = function(e) {
          warning(paste("Failed to extract", metric, "for", cond, ":", e$message))
          NULL
        }
      )
      
      # Skip if results are invalid
      if (is.null(tukey_res)) next
      
      # Convert to dataframe and rename p-value column
      tukey_df <- as.data.frame(tukey_res) %>%
        rownames_to_column("comparison") %>%
        rename(p.adj = `p adj`) %>%  # Fix column name (space to dot)
        mutate(
          condition = cond,
          metric = metric,
          comparison = gsub("-", " vs. ", comparison)
        ) %>%
        filter(p.adj < alpha)  # Now using the renamed column
      
      if (nrow(tukey_df) > 0) {
        sig_results[[paste(cond, metric)]] <- tukey_df
      }
    }
  }
  
  if (length(sig_results) == 0) {
    message("No significant results found at alpha = ", alpha)
    return(NULL)
  } else {
    return(bind_rows(sig_results))
  }
}

# 2. Extract & Clean Results 
alpha_threshold <- 0.05
sig_results <- extract_significant(hill_stats, alpha_threshold)

# Proceed only if results exist
if (!is.null(sig_results)) {
  # Clean labels
  sig_results <- sig_results %>%
    mutate(
      metric = case_when(
        metric == "Hill_q0" ~ "Richness (q=0)",
        metric == "Hill_q1" ~ "Shannon (q=1)",
        metric == "Hill_q2" ~ "Simpson (q=2)",
        TRUE ~ metric
      ),
      condition = gsub("_", " ", condition)
    )
  
  # 3. Visualization 
  hill_sig_plot <- ggplot(sig_results, aes(x = comparison, y = diff)) +
    geom_pointrange(
      aes(ymin = lwr, ymax = upr, color = metric),
      position = position_dodge(width = 0.6),
      size = 0.6
    ) +
    geom_hline(yintercept = 0, linetype = "dashed", color = "red", linewidth = 0.4) +
    facet_grid(
      condition ~ metric,
      scales = "free",
      labeller = labeller(metric = label_wrap_gen(20))
    ) +
    labs(
      title = "Significant Differences in Hill Diversity Metrics",
      subtitle = paste("Tukey HSD post-hoc tests | p <", alpha_threshold),
      x = "Sampling Time Comparisons",
      y = "Mean Difference",
      color = "Diversity Metric"
    ) +
    theme_bw() +
    theme(
      axis.text.x = element_text(angle = 45, hjust = 1, size = 8),
      strip.text = element_text(size = 9, face = "bold"),
      legend.position = "bottom"
    ) +
    scale_color_manual(values = c("#E69F00", "#56B4E9", "#009E73"))
  
  print(hill_sig_plot)
  ggsave("significant_hill_differences.png", width = 14, height = 10, dpi = 300)
  
} else {
  message("No significant results to plot at alpha = ", alpha_threshold)
}

#### NMDS ####
# Compute Bray–Curtis distance from the filtered (unrarefied) data
bray_dist <- distance(ps_filtered, method = "bray")

# Run NMDS with two dimensions. Increase trymax for robustness.
nmds_result <- metaMDS(bray_dist, k = 2, trymax = 100)

# Extract NMDS scores (coordinates) for each sample
nmds_scores <- as.data.frame(scores(nmds_result))
# Add sample metadata to the NMDS scores
nmds_scores <- cbind(nmds_scores, sample_data(ps_filtered))

# Create the NMDS plot
nmds_plot <- ggplot(nmds_scores, aes(x = NMDS1, y = NMDS2, colour = conditions, shape = sampling_time)) +
  geom_point(size = 3) +
  labs(title = "NMDS of Microbial Communities",
       subtitle = "Bray–Curtis distances",
       x = "NMDS1", y = "NMDS2") +
  theme_minimal() +
  scale_colour_brewer(palette = "Set1")

print(nmds_plot)

# PERMANOVA (adonis) 
# Test if community composition differs significantly across conditions and sampling times 
adonis2_result <- adonis2(bray_dist ~ conditions * sampling_time, 
                          data = data.frame(sample_data(ps_filtered)))
print(adonis2_result)

#Envfit analysis
#Identify environmental or metadata variables that best correlate with the NMDS ordinationo
envfit_result <- envfit(nmds_result, data.frame(sample_data(ps_filtered)), perm = 999)
print(envfit_result)
plot(envfit_result, p.max = 0.05, col = "blue")

# Relative abundance of top taxa over time

# Transform counts to relative abundances (unrarefied filtered data)
ps_rel <- transform_sample_counts(ps_filtered, function(x) x / sum(x))

# Agglomerate taxa at the order level
available_ranks <- rank_names(ps_rel)
if("order" %in% available_ranks) {
  ps_order <- tax_glom(ps_rel, taxrank = "order")
} else {
  stop("'order' taxonomic rank is not available in your data.")
}

# Melt the phyloseq object to a long-format data frame for plotting
ps_melt <- psmelt(ps_order)

# 1. Identify TOP TAXA (ensure no "Other" in selection)
top25_taxa <- ps_melt %>% 
  filter(order != "Other") %>%  # Explicitly exclude "Other" if present
  group_by(order) %>% 
  summarise(Total = sum(Abundance)) %>% 
  arrange(desc(Total)) %>% 
  slice(1:10) %>% 
  pull(order)

# 2. Create TaxaGroup with explicit factor levels
ps_melt <- ps_melt %>%
  mutate(
    TaxaGroup = if_else(
      condition = order %in% top25_taxa,
      true = as.character(order),
      false = "Other",
      missing = "Other"  # Handle NA values
    ),
    TaxaGroup = factor(
      TaxaGroup,
      levels = c("Other", top25_taxa)  # Explicit level order
    )
  )

# 3. Create COLOR PALETTE with exact level matching
n_actual_taxa <- length(top25_taxa)  # Might be <25 if data has fewer
taxa_colors <- scales::hue_pal()(n_actual_taxa)
names(taxa_colors) <- top25_taxa  # Must match factor levels exactly

# 4. Combine with "Other" color
fill_colors <- c("Other" = "gray70", taxa_colors)

# 5. Create plot with FORCED color scale
relabund_plot <- ggplot(ps_melt, aes(x = sampling_time, y = Abundance, fill = TaxaGroup)) +
  geom_bar(stat = "identity", position = position_fill(reverse = TRUE)) +
  facet_wrap(~ conditions, ncol = 3) +
  scale_fill_manual(
    name = "Taxonomic Orders",
    values = fill_colors,
    drop = FALSE  # Show all levels in legend
  ) +
  labs(title = "Relative Abundance of Top Orders Across Sampling Times",
       x = "Sampling Time",
       y = "Relative Abundance (%)") +
  theme_minimal() +
  theme(legend.position = "right",
        legend.text = element_text(size = 6.5)) +
  guides(fill = guide_legend(ncol = 1)) +
  scale_y_continuous(labels = percent_format(accuracy = 1))

print(relabund_plot)




library(readxl)
data <- read_xlsx("data.xlsx")

plot(data)


plot(species, CUE, data = data)

library(ggplot2)

# 以CUE为Y轴，species为X轴
ggplot(data, aes(x = species, y = CUE)) +
  geom_point() +
  labs(title = "Species vs CUE") +
  theme_minimal()

model1 <- lm(shannon ~ CUE, data = data)
summary(model1)
# p-value: 0.01187

model2 <- lm(species ~ CUE, data = data)
summary(model2)
# p-value: 0.003409

model5 <- lm(CUE ~ `WATER CONTENT`, data = data)
summary(model5)
# p-value: 0.007404

model6 <- lm(CUE ~ C, data = data)
summary(model6)
# p-value: 1.066e-06

model7 <- lm(CUE ~ PH, data = data)
summary(model7)
# p-value: 0.0007604

model8 <- lm(CUE ~ N, data = data)
summary(model8)

model11 <- lm(CUE ~ simpson, data = data)
summary(model11)

model12 <- lm(shannon ~ N, data = data)
summary(model12)
# p-value: 0.005469

model13 <- lm(shannon ~ C, data = data)
summary(model13)
# p-value: 0.01942

model3 <- lm(shannon ~ `WATER CONTENT`, data = data)
summary(model3)
# p-value: 2.487e-06

model14 <- lm(shannon ~ PH, data = data)
summary(model14)
# p-value: 1.027e-10

model15 <- lm(shannon ~ PH, data = data)
summary(model15)


model16 <- lm(shannon ~ C+N+`WATER CONTENT`+PH, data = data)
summary(model16)

model17 <- lm(CUE ~ C+N+`WATER CONTENT`+PH+shannon, data = data)
summary(model17)


library(lme4)
model_mixed1 <- lmer(shannon ~ CUE + (1 | region), data = data)
summary(model_mixed1)

model_mixed2 <- lmer(CUE ~ C + (1 | region), data = data)
summary(model_mixed2)

model20 <- lm(shannon ~ CUE + factor(region), data = data)
summary(model20)

model21 <- lm(CUE ~ C + factor(region), data = data)
summary(model21)

model_mixed3 <- lmer(shannon ~ C + (1 | region), data = data)
summary(model_mixed3)
AIC(model_mixed3)
BIC(model_mixed3)

model_mixed4 <- lmer(shannon ~ `WATER CONTENT` + (1 | region), data = data)
summary(model_mixed4)
AIC(model_mixed4)
BIC(model_mixed4)

model_mixed5 <- lmer(shannon ~ N + (1 | region), data = data)
summary(model_mixed5)
r.squaredGLMM(model_mixed7)
AIC(model_mixed5)
BIC(model_mixed5)

model_mixed6 <- lmer(shannon ~ PH + (1 | region), data = data)
summary(model_mixed6)
install.packages("MuMIn")
library(MuMIn)
r.squaredGLMM(model_mixed6)
AIC(model_mixed6)
BIC(model_mixed6)


data2<- 


model_mixed11 <- lmer(CUE ~ simpson + (1 | region), data = data)
summary(model_mixed11)

model_mixed12 <- lmer(simpson ~ C + (1 | region), data = data)
summary(model_mixed12)
AIC(model_mixed3)
BIC(model_mixed3)


model_mixed13 <- lmer(simpson ~ `WATER CONTENT` + (1 | region), data = data)
summary(model_mixed13)
AIC(model_mixed4)
BIC(model_mixed4)

model_mixed14 <- lmer(simpson ~ N + (1 | region), data = data)
summary(model_mixed14)
r.squaredGLMM(model_mixed7)
AIC(model_mixed5)
BIC(model_mixed5)

model_mixed15 <- lmer(simpson ~ PH + (1 | region), data = data)
summary(model_mixed15)



AIC(model_mixed6)
BIC(model_mixed6)


data

summary(data$CUE)
sum(is.na(data$CUE))
sum(is.nan(data$CUE))
sum(is.infinite(data$CUE))
data$CUE <- as.numeric(data$CUE)

data$CUE <- as.numeric(data$CUE)

library(dplyr)

data <- data %>%
  mutate(region = substr(name, 1, 3))


library(ggplot2)

ggplot(data, aes(x=shannon, y=CUE, color=region)) +
  geom_point(size=3) + 
  theme_minimal()

ggplot(data, aes(x=C, y=CUE, color=region)) +
  geom_point(size=3) + 
  theme_minimal()

ggplot(data, aes(x=`WATER CONTENT`, y=CUE, color=region)) +
  geom_point(size=3) + 
  theme_minimal()

ggplot(data, aes(x=C, y=shannon, color=region)) +
  geom_point(size=3) + 
  theme_minimal()

ggplot(data, aes(x=C, y=shannon, color=region)) +
  geom_point(size=3) + 
  theme_minimal()

ggplot(data, aes(x=PH, y=shannon, color=region)) +
  geom_point(size=3) + 
  theme_minimal()

ggplot(data, aes(x=C, y=shannon, color=region)) +
  geom_point(size=3) + 
  theme_minimal()

ggplot(data, aes(x=`WATER CONTENT`, y=shannon, color=region)) +
  geom_point(size=3) + 
  theme_minimal()


library(dplyr)

# 计算每个region的中心点（均值）
region_centers <- data %>%
  group_by(region) %>%
  summarise(across(c(shannon, CUE), mean))

# 计算区域之间的距离（比如欧氏距离）
dist_region <- dist(region_centers %>% select(-region))
hc_region <- hclust(dist_region, method="average")  # 层次聚类

# 你可以画出层次树状图
plot(hc_region)

ggplot(data, aes(x=shannon, y=CUE, color=region, group=region)) +
  geom_point(size=3) +
  geom_line() +  # 连接相同region的点
  theme_minimal()

install.packages("ggforce")
library(ggforce)

print(data, n = Inf)

data$CUE[is.na(data$CUE)] <- 0.571

library(dplyr)


library(dplyr)

region_summary <- data %>%
  group_by(region) %>%
  summarise(
    mean_shannon = mean(shannon, na.rm=TRUE),
    mean_simpson = mean(simpson, na.rm=TRUE),
    mean_N = mean(N, na.rm=TRUE),
    mean_C = mean(C, na.rm=TRUE),
    mean_P = mean(P, na.rm=TRUE),
    mean_CUE = mean(CUE, na.rm=TRUE),
    mean_water_content = mean(`WATER CONTENT`, na.rm=TRUE),
    mean_PH = mean(PH, na.rm=TRUE)
  )
nrow(region_summary)
# 提取数值变量，组成矩阵
region_data <- region_summary %>% select(-region)
# 计算距离（如欧氏距离）
dist_region <- dist(region_data)

clust <- hclust(dist_region, method="average")  # 可以选择不同方法
plot(clust, labels=region_summary$region)

region_summary$cluster <- cutree(clust, k=3)


ggplot(region_summary, aes(x=mean_shannon, y=mean_simpson, color=factor(cluster))) +
  geom_point(size=4) +
  labs(title="Clustered Regions", x="Average Shannon", y="Average Simpson", color="Cluster") +
  theme_minimal()

dist_mat <- dist(data[, c("shannon", "CUE")]) 
clust2 <- hclust(dist_mat, method="average")
data$cluster2 <- cutree(clust2, k=6)

library(ggplot2)

library(ggplot2)

# 添加簇标签
data$cluster2 <- cutree(clust2, k=6)

# 绘制散点图（不同簇用不同颜色）
ggplot(data, aes(x=shannon, y=CUE, color=factor(region))) +
  geom_point(size=4) +
  theme_minimal() +
  labs(title="样本的聚类结果", color="簇编号")

region_summary <- data %>%
  group_by(region) %>%
  summarise(
    mean_shannon = mean(shannon, na.rm=TRUE),
    mean_CUE = mean(CUE, na.rm=TRUE)
  )
# 2. 计算距离
dist_region <- dist(region_summary[, c("mean_shannon", "mean_CUE")])

# 3. 分簇（k=6，代表6个region）
cluster_region <- cutree(hclust(dist_region, method="average"), k=6)

# 4. 将簇标签加入region_summary
region_summary$cluster <- cluster_region

ggplot(region_summary, aes(x=mean_shannon, y=mean_CUE, color=factor())) +
  geom_point(size=4) +
  labs(title="Region Clusters", x="Average Shannon", y="Average CUE", color="Cluster") +
  theme_minimal()



"""Script to demultiplex Dita's EMP 16s data"""

conda activate qiime2-2022.2

qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run1' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run1.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run1.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run1.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run1_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run1_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run1_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run1'





qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run2' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run2.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run2.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run2.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run2_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run2_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run2_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run2'





qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run3' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run3.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run3.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run3.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run3_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run3_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run3_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run3'




qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run4' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run4.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run4.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run4.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run4_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run4_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run4_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run4'



qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run5' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run5.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run5.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run5.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run5_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run5_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run5_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run5'




qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run6' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run6.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run6.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run6.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run6_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run6_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run6_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run6'





qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run7' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run7.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run7.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run7.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run7_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run7_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run7_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run7'



qiime tools import \
--type EMPPairedEndSequences \
--input-path '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Run8' \
--output-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run8.qza'


qiime demux emp-paired \
--m-barcodes-file '/home/j/Dropbox/BioinformaticPipeline_Env/MultiplexedFastqs/Dita16sMultiplexed/Barcodes/Run8.tsv' \
--m-barcodes-column barcode-sequence \
--i-seqs  '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run8.qza' \
--p-no-golay-error-correction \
--o-per-sample-sequences '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run8_demux-full.qza' \
--o-error-correction-details '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run8_demux-details.qza'

qiime tools export \
--input-path '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run8_demux-full.qza'  \
--output-path '/home/j/Dropbox/BioinformaticPipeline_Env/FASTQs/Dita16s/Run8'



"""create visualisations of demuxed runs"""

qiime demux summarize \
--i-data '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run1_demux-full.qza'   \
--o-visualization '/home/j/Dropbox/QIIME2/Dita16s_demultiplex/Run1_demux-full.qzv'


region_summary2 <- data %>%
  group_by(region) %>%
  summarise(
    mean_C = mean(C, na.rm=TRUE),
    mean_CUE = mean(CUE, na.rm=TRUE)
  )

dist_mat <- dist(data[, c("C", "CUE")]) 
clust3 <- hclust(dist_mat, method="average")
data$cluster3 <- cutree(clust3, k=6)

print(data, n = Inf)


# 先确保你的数据框叫 data
# 选择用于聚类的变量（如shannon和CUE）
vars_for_clustering <- data[, c("shannon", "CUE")]

# 设置随机种子（保证结果可重复）
set.seed(123456)

# 进行k-means，簇数设为6（根据你的区域数）
k <- 6
kmeans_res <- kmeans(vars_for_clustering, centers=k)
kmeans_res


install.packages("useful")
library(useful)
plot(kmeans_res, data=data)
plot(kmeans_res, data=data, class="region")
# 把簇类别加入原数据
data$cluster_kmeans <- kmeans_res$cluster


vars_for_clustering2 <- data[, c("C", "CUE")]

# 设置随机种子（保证结果可重复）
set.seed(123456)

# 进行k-means，簇数设为6（根据你的区域数）
k <- 6
kmeans_res2 <- kmeans(vars_for_clustering2, centers=k)
kmeans_res2


install.packages("useful")
library(useful)
plot(kmeans_res, data=data)
plot(kmeans_res2, data=data, class="region")
# 把簇类别加入原数据
data$cluster_kmeans <- kmeans_res$cluster


# 查看每个样本的簇类别
print(data$cluster_kmeans)

# 你可以用这里的簇标签作图
library(ggplot2)

ggplot(data, aes(x=shannon, y=CUE, color=factor(cluster_kmeans))) +
  geom_point(size=3) +
  labs(title="k-means 聚类结果", x="Shannon指数", y="CUE", color="簇") +
  theme_minimal()


data2 <- read_xlsx("data.xlsx")
data2

data2 <- data2 %>%
  mutate(region = substr(name, 1, 3))

model_mixed20 <- lmer(shannon ~ `c:n` + (1 | region), data = data2)
summary(model_mixed20)
r.squaredGLMM(model_mixed7)
AIC(model_mixed5)
BIC(model_mixed5)

model_mixed21 <- lmer(`shannon-2` ~ `c:n` + (1 | region), data = data2)
summary(model_mixed21)

model_mixed22 <- lmer(CUE ~ `c:n` + (1 | region), data = data2)
summary(model_mixed22)

#
model_mixed23 <- lmer(`shannon-2` ~ CUE + (1 | region), data = data2)
summary(model_mixed23)

model_mixed24 <- lmer(`shannon-2` ~ C + (1 | region), data = data2)
summary(model_mixed24)

model_mixed25 <- lmer(`shannon-2` ~ N + (1 | region), data = data2)
summary(model_mixed25)

model_mixed24 <- lmer(`shannon-2` ~  + (1 | region), data = data2)
summary(model_mixed24)

#
model_mixed25 <- lmer(`shannon-2` ~ `WATER CONTENT` + (1 | region), data = data2)
summary(model_mixed25)

model_mixed26 <- lmer(`shannon-2` ~ PH + (1 | region), data = data2)
summary(model_mixed26)

model_mixed30 <- lmer(`simpson-2` ~ PH + (1 | region), data = data2)
summary(model_mixed30)

#
model_mixed31 <- lmer(`simpson-2` ~ `WATER CONTENT` + (1 | region), data = data2)
summary(model_mixed31)

#
model_mixed32 <- lmer(`simpson-2` ~  N + (1 | region), data = data2)
summary(model_mixed32)

model_mixed33 <- lmer(`simpson-2` ~  C + (1 | region), data = data2)
summary(model_mixed33)

model_mixed34 <- lmer(`simpson-2` ~  CUE + (1 | region), data = data2)
summary(model_mixed34)

model_mixed40 <- lmer(CUE ~ shannon + `shannon-2`  + (1 | region), data = data2)
summary(model_mixed40)



str(data2$CUE)
data2$CUE <- as.numeric(as.character(data2$CUE))
data2$CUE
data2$CUE[is.na(data2$CUE)] <- 0.571