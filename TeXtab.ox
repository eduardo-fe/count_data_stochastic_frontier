TeXtab(M) 
{
 
decl n=rows(M), m=columns(M), i, j, s;
 

print("\n \\begin{table}[tp]");
print("\n \\begin{center}");
decl a=sprint("l");
for(i=0;i<n;++i)
{
	
	s=sprint("beta_",i,"&");
	for(j=0;j<m;++j)
	{
		if(i==0)
		{
		a=a~sprint("c");
		}
		
		if(j==m-1 )
		{
		s=s~sprint(M[i][j], "\\\\");
		if( i==0)
		{
		print("\n \\begin{tabular}{", a,"}");
		}
					}
		else
		{
		s=s~sprint(M[i][j], " & ");
		}
		
		
	}


	print("\n", s);
}
print("\n \\end{tabular}");
print("\n \\end{center}");
print("\n \\caption{A caption}");
print("\n \\label{}");
print("\n \\end{table}");

}