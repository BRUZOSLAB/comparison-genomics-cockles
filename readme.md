#**Comparative genomics analysis scripts**
#Cockle Genome Assembly Quality Assessment and Comparison


This project focuses on the basic quality assessment (QC) and comparative analysis of three publicly available cockle genome assemblies belonging to two European cockle species, *Cerastoderma edule* and *Cerastoderma glaucum*.

The analysis is done using **SeqKit v2.14.0** and **QUAST v5.3.0** to evaluate assembly statistics, sequence continuity, GC content, and the distribution of ambiguous bases (N).

The genomic data  (FASTA files, assembly reports, assembly statistics and MD5 checksum file) were obtained from the National Center for Biotechnology Information (NCBI).

## Genome Assemblies

Three genome assemblies were selected for comparison:

| Assembly ID   |          Species        |  Assembly version |  NCBI accession |

| Cedule_V12    | *Cerastoderma edule*    | V1.2              | GCA_947846245.1 |
| Cedule_Sanger | *Cerastoderma edule*    | xbCerEdul1.1      | GCA_963989375.1 |
| Cglaucum_hap1 | *Cerastoderma glaucum*  | xbCerGlau2.hap1.1 | GCA_964341395.1 |


## workflow

- Retrieve and validate the three genome assemblies from NCBI.
- Select Primary Assembly sequences for a consistent comparison.
- Calculate basic assembly statistics using SeqKit.
- Assess assembly continuity and sequence characteristics using QUAST.
- Compare scaffold-level and contig-level assembly statistics across the three assemblies.

## Software and Tools

| Software / Tool |

| SeqKit | 2.14.0 | FASTA processing and assembly statistics |
| QUAST  | 5.3.0  | Genome assembly quality assessment       |



## detailed Workflow

## 1. Genome Download

For each assembly, the following files were downloaded from the NCBI

- Genomic FASTA file (`.fna.gz`)
- Assembly report (`assembly_report.txt`)
- Assembly statistics (`assembly_stats.txt`)
- MD5 checksum file (`md5checksums.txt`)

## 2. File Integrity Verification

MD5 checksums were used to verify the integrity of the downloaded genomic FASTA, assembly report, and assembly statistics files.

The compressed FASTA files were additionally tested using `gzip -t` to confirm that they could be decompressed without errors (It normally produces no output when successful).

## 3. Primary Assembly Preparation

The NCBI assembly reports were used to identify sequences belonging to the Primary Assembly.

GenBank accession IDs were extracted from column 5, selecting records labelled `Primary Assembly` in column 8.

The selected sequences were extracted from the original genomic FASTA files using SeqKit.

This approach focuses on primary chromosome sequences and unplaced primary scaffolds while excluding non-nuclear sequences.

The extracted sequence IDs were subsequently checked against the selected ID lists.

### 4. Assembly Statistics Using SeqKit

SeqKit was used to calculate basic assembly statistics for the prepared FASTA files.

The following parameters were evaluated:

- Number of sequences
- Total assembly length
- Minimum and maximum sequence length
- Average sequence length
- N50 and L50
- Number of ambiguous bases (N)

The `-G Nn` option was used to count N/n bases as gaps.

Output: results/SeqKit_stats.tsv

### 5. Assembly Quality Assessment Using QUAST

QUAST was run separately for each prepared genome assembly using the following parameters:

- `--large`: Designed for large genome assemblies.
- `--min-contig 1`: Retains sequences of at least 1 bp.
- `--split-scaffolds`: Splits scaffolds at long runs of Ns to assess gap-separated contig statistics.
- No reference genome used; therefore, the assessment was performed in reference-free mode.

The following statistics were evaluated:

- Number of scaffolds and gap-split contigs
- Total assembly length
- N50 and L50
- GC content
- Number of Ns per 100 kbp

Each assembly has an individual QUAST output directory containing its HTML report, TSV report, and log file.


