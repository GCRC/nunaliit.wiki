#!/usr/bin/perl

# This script is used for making a table of content from a md file.
# Usage:
# 
# toc.pl <file>
#
# where <file> is the file name of the md file
#
# This outputs a HTML fragment that represents the Table of Contents
# (TOC) generated from the MD file structure. 

my $numArgs = $#ARGV + 1;

if( $numArgs < 1 ){
	print STDERR qq|You must provide a file name\n|;
	exit;
};

TocFromFile($ARGV[0]);

sub TocFromFile
{
	my ($file) = @_;

	open FILE, "<$file" or die $!;
	
	my $opened = 0;
	my $firstLevel = -1;
	my $currentLevel = -1;
	print qq|<ol>\n|;

	while (my $line = <FILE>)
	{
		if( $line =~ m/<a\s+name="([^"]*)"\s*>(.*)<\/a>/ ) {
			my $ref = $1;
			my $label = $2;
			
			if( $line =~ m/<h([0-9]+)>/ ) {
				my $level = $1;

				if( $level == $currentLevel ){
					--$opened;	
					print qq|</li>\n|;
				}
				
				if( $firstLevel < 0 ){
					$firstLevel = $level;
					$currentLevel = $level;
				}
				
				if( $level > $currentLevel ){
					print qq|\n<ul>\n|;
				} elsif( $level < $currentLevel ){
					print qq|</li>\n|;
					--$opened;	

					while( $currentLevel > $level ){
						print qq|</ul>\n</li>\n|;
						--$opened;	
						--$currentLevel;
					}
				}

				$currentLevel = $level;
		
				++$opened;
				print qq|<li><a href="#${ref}">${label}</a>|;
			}
		}
	}

	if( $opened > 0 ){
		print qq|</li>\n|;
		--$opened;	
	}	
	
	while( $currentLevel > $firstLevel ){
		print qq|</ul>\n</li>\n|;
		--$opened;	
		--$currentLevel;
	}

	while( $opened > 0 ){
		print qq|</li>\n|;
		--$opened;	
	}	

	print qq|</ol>\n|;

	close(FILE);
}
