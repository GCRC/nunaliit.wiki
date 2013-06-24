#!/usr/bin/perl

# This script is used for making a test HTML page of a md file.
# Usage:
# 
# test.pl <file>
#
# where <file> is the file name of the md file
#
# This creates a file named test.html that contains the content of the md file. 

my $numArgs = $#ARGV + 1;

if( $numArgs < 1 ){
	print STDERR qq|You must provide a file name\n|;
	exit;
};

TestHtml($ARGV[0]);

sub TestHtml
{
	my ($file) = @_;

	open OUTFILE, ">test.html" or die $!;

	open INFILE, "<$file" or die $!;
	
	print OUTFILE qq|<html>\n|;
	print OUTFILE qq|<head>\n|;
	print OUTFILE qq|<title>Documentation</title>\n|;
	print OUTFILE qq|</head>\n|;
	print OUTFILE qq|<body>\n|;

	while (my $line = <INFILE>)
	{
		print OUTFILE qq|$line\n|;
	}

	print OUTFILE qq|</body>\n|;

	close(INFILE);
	close(OUTFILE);
}
