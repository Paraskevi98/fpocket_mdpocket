# md_pocket: MAVISp Combined Pocket Detection

mdpocket: is a computational tool developed to analyze transient binding pockets across molecular dynamics (MD) trajectories of proteins. Unlike fpocket, which identifies potential ligand-binding sites in static protein structures, mdpocket tracks how pockets appear, disappear, and evolve during the 
course of an MD simulation. Using input from aligned trajectories and a reference structure, it maps pocket occurrence frequencies and extracts dynamic descriptors such as pocket volume, persistence, and druggability potential. This enables the identification of cryptic or transient sites that may be inaccessible in a single conformation, making mdpocket a valuable tool for structure-based drug design targeting flexible or dynamic protein regions.

## Requirements

- GROMACS (http://www.gromacs.org) (for trajectory preprocessing)
- **Trajectory file** (e.g. .xtc, .dcd)
- **Topology file** (e.g. .tpr, .psf, .prmtop)
- residuetypes.dat
- Reference structure file (e.g. .gro, .pdb)
- VMD or PyMOL for visualization

## Usage 
do.sh for dynamic pocket detection

## To run 
	# 1. activate gromacs

	. /usr/local/gromacs-2024/bin/GMXRC

	# 2. best-superimpose the trajectory frames to a reference conformation, and skip frames for speed

	echo -e "4\n1" | gmx trjconv -f traj_comp.xtc -s sim.tpr -fit rot+trans -o traj_comp_aligned.xtc -dt 200

	# 3. convert tpr or tpr-coordinates containing file to pdb

	gmx trjconv -f update.gro -o update.pdb

	# 4. run mdpocket

	mdpocket --trajectory_file traj_comp_aligned.xtc --trajectory_format xtc -f update.pdb -o mdpocket_exploration_output

	# 5. check the pockets of output files and select the pocket of interest, create a pdb file and run

	mdpocket --trajectory_file traj_comp_aligned.xtc --trajectory_format xtc -f update.pdb --selected_pocket pocket_file.pdb

## Output
After a successful run, md_pocket creates a folder named <input>_out/ containing:

- **mdpout_mdpocket.pdb**: All detected pockets over the trajectory
- **mdpout_mdpocket_atoms.pdb**: Atoms contributing to pocket formation
- **mdpout_descriptors.txt**: Pocket descriptors over time (volume, polarity, etc.)
- **mdpocket_exploration_output_dens.dx**: Pocket occurrence density map
- **mdpocket_exploration_output_dens_iso_8.pdb**: Isosurface of density at threshold 8
- **mdpocket_exploration_output_freq.dx**: Frequency map of pocket occurrence
- **mdpocket_exploration_output_freq_iso_0_5.pdb**: Frequency isosurface for visualization (threshold = 0.5)
- **topol.pdb**: Topology (likely exported PDB for visualization or secondary processing)
- **my_pocket_your_variant_name_full.pdb**: Selected or refined pocket for further analysis
- **time.txt**:	Time index file

For more information: http://fpocket.sourceforge.net
