# we need to start in a directory with:
#	trajectory file
#	topology file (tpr)
#	residuetypes.dat
#	update.gro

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
