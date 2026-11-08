(
 block_scalar
 	(block_scalar_header
	  (block_scalar_indicator) @_indicator
	)
	(block_scalar_content) @bash
	(#match? @_indicator "\\|")
 )
