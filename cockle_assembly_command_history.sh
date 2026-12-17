#Cockle Genome Assembly Comparison

#Project 

#The project performs basic quality assessment (QC) and comparison of
#three cockle genome assemblies using **SeqKit v2.14.0** and **QUAST v5.3.0**. 
set -e
# Initialise Conda
source ~/miniforge3/etc/profile.d/conda.sh



#Genome assemblies

  
  #Cedule_V12      Cerastoderma edule        V1.2                `GCA_947846245.1`
                                                   
  #Cedule_Sanger   Cerastoderma edule       xbCerEdul1.1        `GCA_963989375.1`
                                                    
  #Cglaucum_hap1   Cerastoderma glaucum     xbCerGlau2.hap1.1   `GCA_964341395.1`
                                                  
 

#The genomic FASTA files and their assembly reports and statistics were obtained from the NCBI Assembly.



#Workflow

#The workflow is organised into the following stages:

#1.  Download genomic FASTA files, assembly reports, assembly statistics,and MD5 checksum files from NCBI.
#2.  Verify downloaded files using MD5 checksums and test the compressed FASTA files.
#3.  Prepare FASTA files containing the selected Primary Assembly sequences.
#4.  Calculate statistics for the prepared FASTA files using SeqKit.
#5.  Run QUAST separately for each prepared assembly, without a reference genome.
#6.  Retain the QUAST HTML, TSV, and log reports for each assembly.
#7.  Compare scaffold-level and gap-split assembly statistics across the three genomes.





# Move to the project folder
cd ~/cockle_qc


# Make project folders
mkdir -p "raw downloads/Cedule_V12"
mkdir -p "raw downloads/Cedule_Sanger"
mkdir -p "raw downloads/Cglaucum_hap1"
mkdir -p "prepared assemblies"
mkdir -p results
mkdir -p logs

# --------------------------------------------------
# 1. Download the three genome assemblies
# --------------------------------------------------

cd ~/cockle_qc/"raw downloads"/Cedule_V12

wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/947/846/245/GCA_947846245.1_V1.2/GCA_947846245.1_V1.2_genomic.fna.gz
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/947/846/245/GCA_947846245.1_V1.2/GCA_947846245.1_V1.2_assembly_report.txt
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/947/846/245/GCA_947846245.1_V1.2/GCA_947846245.1_V1.2_assembly_stats.txt
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/947/846/245/GCA_947846245.1_V1.2/md5checksums.txt

cd ~/cockle_qc/"raw downloads"/Cedule_Sanger

wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/963/989/375/GCA_963989375.1_xbCerEdul1.1/GCA_963989375.1_xbCerEdul1.1_genomic.fna.gz
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/963/989/375/GCA_963989375.1_xbCerEdul1.1/GCA_963989375.1_xbCerEdul1.1_assembly_report.txt
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/963/989/375/GCA_963989375.1_xbCerEdul1.1/GCA_963989375.1_xbCerEdul1.1_assembly_stats.txt
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/963/989/375/GCA_963989375.1_xbCerEdul1.1/md5checksums.txt

cd ~/cockle_qc/"raw downloads"/Cglaucum_hap1

wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/964/341/395/GCA_964341395.1_xbCerGlau2.hap1.1/GCA_964341395.1_xbCerGlau2.hap1.1_genomic.fna.gz
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/964/341/395/GCA_964341395.1_xbCerGlau2.hap1.1/GCA_964341395.1_xbCerGlau2.hap1.1_assembly_report.txt
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/964/341/395/GCA_964341395.1_xbCerGlau2.hap1.1/GCA_964341395.1_xbCerGlau2.hap1.1_assembly_stats.txt
wget -c https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/964/341/395/GCA_964341395.1_xbCerGlau2.hap1.1/md5checksums.txt

# --------------------------------------------------
# 2. Check the downloaded files
# --------------------------------------------------

cd ~/cockle_qc/"raw downloads"/Cedule_V12
grep -E 'GCA_947846245.1_V1.2_(genomic.fna.gz|assembly_report.txt|assembly_stats.txt)$' md5checksums.txt > checksums_to_check.txt
test "$(wc -l < checksums_to_check.txt)" -eq 3
md5sum -c checksums_to_check.txt > ~/cockle_qc/logs/Cedule_V12_MD5_check.txt
gzip -t GCA_947846245.1_V1.2_genomic.fna.gz

echo "Cedule_V12 file checks passed."

cd ~/cockle_qc/"raw downloads"/Cedule_Sanger
grep -E 'GCA_963989375.1_xbCerEdul1.1_(genomic.fna.gz|assembly_report.txt|assembly_stats.txt)$' md5checksums.txt > checksums_to_check.txt
test "$(wc -l < checksums_to_check.txt)" -eq 3
md5sum -c checksums_to_check.txt > ~/cockle_qc/logs/Cedule_Sanger_MD5_check.txt
gzip -t GCA_963989375.1_xbCerEdul1.1_genomic.fna.gz

echo "Cedule_Sanger file checks passed."

cd ~/cockle_qc/"raw downloads"/Cglaucum_hap1
grep -E 'GCA_964341395.1_xbCerGlau2.hap1.1_(genomic.fna.gz|assembly_report.txt|assembly_stats.txt)$' md5checksums.txt > checksums_to_check.txt
test "$(wc -l < checksums_to_check.txt)" -eq 3
md5sum -c checksums_to_check.txt > ~/cockle_qc/logs/Cglaucum_hap1_MD5_check.txt
gzip -t GCA_964341395.1_xbCerGlau2.hap1.1_genomic.fna.gz

echo "Cglaucum_hap1 file checks passed."



# --------------------------------------------------
# 3. Save the software versions
# --------------------------------------------------

cd ~/cockle_qc

conda activate seqkit_env
seqkit version > logs/seqkit_version.txt
conda list --explicit > logs/seqkit_environment.txt

conda activate quast_env
quast.py --version > logs/quast_version.txt
conda list --explicit > logs/quast_environment.txt



# --------------------------------------------------
# # 4. PREPARE THE FASTA FILES
# The assembly report tells us which sequences belong to the Primary Assembly.
# Column 5 contains the sequence ID; column 8 says whether it is Primary Assembly.
# This keeps chromosomes and unplaced primary scaffolds.
# Do not include non-nuclear sequences.
# --------------------------------------------------

conda activate seqkit_env


# Cerastoderma edule V1.2
# Cedule_V12
awk -F '\t' '$8 == "Primary Assembly" {print $5}' "raw downloads/Cedule_V12/GCA_947846245.1_V1.2_assembly_report.txt" > "prepared assemblies/Cedule_V12_ids.txt"
seqkit grep -f "prepared assemblies/Cedule_V12_ids.txt" "raw downloads/Cedule_V12/GCA_947846245.1_V1.2_genomic.fna.gz" -o "prepared assemblies/Cedule_V12_primary.fasta"

# Cedule_Sanger
awk -F '\t' '$8 == "Primary Assembly" {print $5}' "raw downloads/Cedule_Sanger/GCA_963989375.1_xbCerEdul1.1_assembly_report.txt" > "prepared assemblies/Cedule_Sanger_ids.txt"
seqkit grep -f "prepared assemblies/Cedule_Sanger_ids.txt" "raw downloads/Cedule_Sanger/GCA_963989375.1_xbCerEdul1.1_genomic.fna.gz" -o "prepared assemblies/Cedule_Sanger_primary.fasta"

# Cglaucum_hap1
awk -F '\t' '$8 == "Primary Assembly" {print $5}' "raw downloads/Cglaucum_hap1/GCA_964341395.1_xbCerGlau2.hap1.1_assembly_report.txt" > "prepared assemblies/Cglaucum_hap1_ids.txt"
seqkit grep -f "prepared assemblies/Cglaucum_hap1_ids.txt" "raw downloads/Cglaucum_hap1/GCA_964341395.1_xbCerGlau2.hap1.1_genomic.fna.gz" -o "prepared assemblies/Cglaucum_hap1_primary.fasta"

# -----------------------------------------------------------------------
#- awk reads the report.
# -F '\t' tells it that columns are separated by tabs.
#- $8 means column 8.
#- $5 means column 5.
#- print $5 extracts the accession ID when column 8 says Primary Assembly.
# -----------------------------------------------------------------------


# Check the extracted sequence IDs

seqkit seq -n -i "prepared assemblies/Cedule_V12_primary.fasta" > "prepared assemblies/Cedule_V12_extracted_ids.txt"

LC_ALL=C sort "prepared assemblies/Cedule_V12_ids.txt" > "prepared assemblies/Cedule_V12_ids.txt.sorted"
LC_ALL=C sort "prepared assemblies/Cedule_V12_extracted_ids.txt" > "prepared assemblies/Cedule_V12_extracted_ids.txt.sorted"

diff -u "prepared assemblies/Cedule_V12_ids.txt.sorted" "prepared assemblies/Cedule_V12_extracted_ids.txt.sorted"



seqkit seq -n -i "prepared assemblies/Cedule_Sanger_primary.fasta" > "prepared assemblies/Cedule_Sanger_extracted_ids.txt"

LC_ALL=C sort "prepared assemblies/Cedule_Sanger_ids.txt" > "prepared assemblies/Cedule_Sanger_ids.txt.sorted"
LC_ALL=C sort "prepared assemblies/Cedule_Sanger_extracted_ids.txt" > "prepared assemblies/Cedule_Sanger_extracted_ids.txt.sorted"

diff -u "prepared assemblies/Cedule_Sanger_ids.txt.sorted" "prepared assemblies/Cedule_Sanger_extracted_ids.txt.sorted"



seqkit seq -n -i "prepared assemblies/Cglaucum_hap1_primary.fasta" > "prepared assemblies/Cglaucum_hap1_extracted_ids.txt"

LC_ALL=C sort "prepared assemblies/Cglaucum_hap1_ids.txt" > "prepared assemblies/Cglaucum_hap1_ids.txt.sorted"
LC_ALL=C sort "prepared assemblies/Cglaucum_hap1_extracted_ids.txt" > "prepared assemblies/Cglaucum_hap1_extracted_ids.txt.sorted"

diff -u "prepared assemblies/Cglaucum_hap1_ids.txt.sorted" "prepared assemblies/Cglaucum_hap1_extracted_ids.txt.sorted"


# If diff gives no output, the ID lists match

# --------------------------------------------------
# 5. Calculate assembly statistics with SeqKit
# -a reports N50 and other statistics.
# -G Nn counts N bases as gaps.
# --------------------------------------------------

seqkit stats -a -T -G Nn \
"prepared assemblies/Cedule_V12_primary.fasta" \
"prepared assemblies/Cedule_Sanger_primary.fasta" \
"prepared assemblies/Cglaucum_hap1_primary.fasta" \
> results/SeqKit_stats.tsv


# --------------------------------------------------
# 6. RUN QUAST
# Each genome gets its own results folder.
# --large informs quast that the genomes are large
# --min-contig 1 keeps sequences of at least 1 base.
# --split-scaffolds splits scaffolds at long runs of Ns for contig statistics.
# No reference genome is supplied, so this is reference-free QUAST.
# -o specifies the output directory
# --------------------------------------------------

conda activate quast_env

quast.py --large --min-contig 1 --split-scaffolds \
"prepared assemblies/Cedule_V12_primary.fasta" \
-o "results/QUAST_Cedule_V12"

quast.py --large --min-contig 1 --split-scaffolds \
"prepared assemblies/Cedule_Sanger_primary.fasta" \
-o "results/QUAST_Cedule_Sanger"

quast.py --large --min-contig 1 --split-scaffolds \
"prepared assemblies/Cglaucum_hap1_primary.fasta" \
-o "results/QUAST_Cglaucum_hap1"

# --------------------------------------------------
# 7. Check that the QUAST reports were created
# --------------------------------------------------

# Cedule_V12
test -s "results/QUAST_Cedule_V12/report.html"
test -s "results/QUAST_Cedule_V12/report.tsv"
test -s "results/QUAST_Cedule_V12/quast.log"

# Cedule_Sanger
test -s "results/QUAST_Cedule_Sanger/report.html"
test -s "results/QUAST_Cedule_Sanger/report.tsv"
test -s "results/QUAST_Cedule_Sanger/quast.log"

# Cglaucum_hap1
test -s "results/QUAST_Cglaucum_hap1/report.html"
test -s "results/QUAST_Cedule_Sanger/report.tsv"
test -s "results/QUAST_Cglaucum_hap1/quast.log"
echo "The cockle genome quality-control workflow using seqkit and quast is complete."
