VNM.class: VNM.jj TestVNM.java Token.java 
	javacc VNM.jj
	javac  *.java
Token.java: VNM.jj
	javacc VNM.jj
clean:
	rm -f *.class
	rm -f VNMTokenManager.java VNMConstants.java VNM.java
	rm -f Token.java TokenMgrError.java SimpleCharStream.java ParseException.java