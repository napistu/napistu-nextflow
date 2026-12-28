// Export and packaging CLI calls
process EXPORT_NAPISTU_GRAPH {
    memory '16.GB'
    time '1.h'
    
    input:
    path sbml_dfs
    
    output:
    path "napistu_graph.pkl", emit: igraph
    
    script:
    """
    python -m napistu exporter export_napistu_graph \\
        -g regulatory \\
        -w mixed \\
        ${sbml_dfs} \\
        napistu_graph.pkl
    """
}

process EXPORT_DISTANCES {
    memory '32.GB'
    cpus 8
    time '2.h'
    
    input:
    path igraph
    
    output:
    path "precomputed_distances.parquet", emit: distances
    
    script:
    """
    python -m napistu exporter export_precomputed_distances \\
        -s 3 \\
        -q 0.3 \\
        -w "['weight', 'upstream_weight']" \\
        ${igraph} \\
        precomputed_distances.parquet
    """
}

process EXPORT_SBML_DFS_TABLES {
    memory '8.GB'
    time '30.min'
    
    input:
    path sbml_dfs
    
    output:
    path "sbml_dfs_tables", emit: tables_dir
    
    script:
    """
    python -m napistu exporter export_smbl_dfs_tables \\
        ${sbml_dfs} \\
        sbml_dfs_tables
    """
}