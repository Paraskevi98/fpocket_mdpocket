# Fpocket: MAVISp Combined Pocket Detection

fpocket is an algorithm designed for the identification of potential binding pockets in protein structures. Utilizing input in the form of PDB files, it
facilitates the detection of ligand-binding sites on a single PDB structure. The method employs Voronoi tessellation, allowing for high computational efficiency, making it especially suitable for large-scale screening of protein pockets and for the development of scoring functions that characterize 
these sites. Recent advancements have extended its functionality to include pocket detection along molecular dynamics (MD) trajectories, along with the evaluation of pocket volume and druggability.

## Requirements

- PDB file
- VMD or PyMOL for visualization

## Usage 
do.sh for static pocket detection

## To run 
fpocket -f your_file.pdb

## Output
After a successful run, fpocket creates a folder named <input>_out/ containing:

- **Ranked pockets**: A combined PDB file showing all detected pockets ranked by score  
- **Individual pocket files**: Separate PDB and PQR files for each predicted pocket  
- **Pocket scoring files**: Descriptor files with pocket volume, polarity, hydrophobicity, and druggability scores  
- **Summary file**: pockets_info.txt with an overview of all detected pockets

For more information: http://fpocket.sourceforge.net
