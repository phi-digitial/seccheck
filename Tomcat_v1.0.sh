#!/bin/sh
#!c:/nanumsecsec/bin/sh
#You can excute this script using command such as "sh ./scropt.sh" in both
#Unix and Windows Envrionment.
#Don't forget to install the unixutils package and update PAth variable
#under Windows. Not Applicable for Unix.
LANG=C
export LANG
BUILD_VER=1.0
LAST_UPDATE=2016.6.13

## NOTICE
## This is for Tomcat 4.x, 5.x, 6.x and 7.x Server running under all Unix-like and
#all Windows system which Unixutils are installed including the Z-shell.
#You can get the Unixutils from sourceforge
## Thanks.
#echo ""
echo "####################################################################"
echo "     Copyright (c) 2016 nanumsecsec Co. Ltd. All Rights Reserved.      "
echo "   Apache Vulnerability Scanner Version $BUILD_VER ($LAST_UPDATE)   "
echo "####################################################################"
echo ""
echo ""
echo "######### Starting Apache Tomcat Vulnerability Checker $BUILD_VER #########"

echo ""
echo ""
os=`uname`
if [ "$os" = "WindowsNT" ]; then
	alias ls=c:/nanumsecsec/bin/ls
	alias grep=c:/nanumsecsec/bin/grep
	alias awk=c:/nanumsecsec/bin/gawk
	alias find=c:/nanumsecsec/bin/find
	alias tr=c:/nanumsecsec/bin/tr
	alias wget=c:/nanumsecsec/bin/wget
	alias cat=c:/nanumsecsec/bin/cat
	alias date=c:/nanumsecsec/bin/date


fi
_HOSTNAME=`hostname`
os=`uname`
_DATE=`date +%Y%m%d`

OUTFILE=${_HOSTNAME}__Tomcat__${_DATE}__result.txt
TMPFILE=${_HOSTNAME}__Tomcat__${_DATE}__result_tmp.txt 
SUMMARY=${_HOSTNAME}__Tomcat__${_DATE}__result_summary.txt
PORTFILE=${_HOSTNAME}__Tomcat__${_DATE}__result_port.txt
SOURCELIST=tmp_${_HOSTNAME}__Tomcat__${_DATE}__result_sourcelist.txt


# Support "echo -n " in SunOS Envrionment
if [ "$os" = "SunOS" ]; then
	alias echo=/usr/ucb/echo
fi
if [ \("$os" = "AIX"\) -o \("$os" = "SunOS"\) ]; then
	alias ifconfig=/usr/sbin/ifconfig
fi
#echo [DEBUG] os=$os
if [ "$os" = "WindowsNT" ]; then
	shortver=`reg query "HKLM\Soft\ware\Apache Software Foundation\Tomcat" | tail -1 | tr -d "[]"`
	#echo [DEBUG] shortver=$shortver
		if [ "$shortver" != ""]; then
			version=`reg query 'HKLM\Software\Apache Software Foundation\Tomcat\'$shortver|grep -i version | awk -F" " '{print $3}'`
			if [ -z $version ]; then
				version="$shortver"
			fi
			#echo "[DEBUG] version=$version"
			if [ "`echo $version | awk -F. '{print $1}'`" = "4" ]; then
				#echo reg query 'HKML\Software\Apache Software Foundation\Tomcat\'$shortver
				home=`reg query 'HKML\Software\Apache Software Foundation\Tomcat\'$shortver | grep -i REG_SZ | awk '{print $2,$3,$4,$5,$6,$7}'`
			else
				home=`reg query 'HKML\Software\Apache Software Foundation\Tomcat\'$shortver | grep -i installPath | awk '{print $3,$4,$5,$6,$7}'`
				fi
				#echo "[DEBUG] home=$home"
			else
				tomcatver=`reg query "HKLM\SYSTEM\CurrentControlSet\Services" | grep -i tomcat | tr -d "[]"`
				version=`reg query 'HKLM\SYSTEM\CurrentControlSet\Services\'$tomcatver \ grep Description | gawk -F" " '{print $5}'`
			fi
			version=${version:-"0.0.0"}
		else
			home=`ps -ef |grep tomcat|awk -F'Dcatalina.home' '{print $2}' | awk '{print $1}' | awk -F'=' '{print $2}' | grep -v ^$`
			base=`ps -ef |grep tomcat|awk -F'Dcatalina.base' '{print $2}' | awk '{print $1}' | awk -F'=' '{print $2}' | grep -v ^$`
		fi
		if [ "$os" = "WindowsNT" ]; then
			echo "$home" | sed -e 's/\\/\//g' > $TMPFILE
			home=`cat $TMPFILE`
			rm -f $TMPFILE
		fi
		home=${home:-unknown}
		catalina_home=${home}
		echo "CATALINA_HOME=$home"
		base=${base:-$home}
		catalina_base=${base}
		echo "CATALINA_BASE=$base"
			echo ''
		echo " Enter the Tomcat Installation Directory (ex. $home)"
		while true
		do
			echo -n "(default: $home, if correct, type to [Enter]) : "
			read tomcat
			if [ "$tomcat" ]
				then
				if [ -d "$tomcat" ]
					then
					break
				else
					echo " Not exist directory specified, Try again!"
					echo ""
				fi
				#<!-- 
				elif [ -z "$tomcat" ]; then
					tomcat=${tomcat:-$home}
					break
				#-->
			else
				echo " Wrong directory, Try again!"
				echo ""
			fi
		done
		#echo "DEBUG: $tomcat"
		if [ "$tomcat" = "unknown" ]; then
			echo "ERROR: You should check the execution environment"
			
			exit 
		fi
		version=`sh "$tomcat"/bin/catalina.sh version |grep version|awk -F':' '{print $2}'|awk -F'/' '{print $2}'`
		conf="$tomcat"/conf
		rm -f $OUTFILE
		rm -f $SUMMARY
		rm -f $PORTFILE
		rm -f $SOURCELIST
		if [ "$home" != "unknown" ];
			then
			catalina_home=${home}
		else
			cataline_home=${tomcat}
		fi
		#echo '[현재 Tomcat 설치 경로]'
		#ps -ef | grep tomcat|awk -F'home' '{print $2}'| awk '{print $1}'|awk -F'=' '{print $2}' | grep -v ^$
		echo "" >> $OUTFILE
echo "**************************************** 시스템 정보 ****************************************" >> $OUTFILE
ifconfig -a  >> $OUTFILE
uname -a >> $OUTFILE
echo "*********************************************************************************************" >> $OUTFILE
echo "******************************************* Start *******************************************" >> $OUTFILE
echo '---------------------------------------------------------------------------------------------' >> $OUTFILE
echo " Apache Tomcat $version Vulnerability Scanner Version $BUILD_VER($LAST_UPDATE)"  >> $OUTFILE
echo " HOSTNAME: `hostname`" >> $OUTFILE
echo " `uname -a`" >> $OUTFILE
echo ' $CATALINA_HOME:' "$catalina_home" >> $OUTFILE 
echo " Start at `date` " >> $OUTFILE
echo "---------------------------------------------------------------------------------------------" >> $OUTFILE
echo "---------------------------------------------------------------------------------------------" >> $OUTFILE


TOMCAT_01(){
echo -n '[ WS-01. 관리자 콘솔 관리 ] =============================================================='
echo '=============================================================================================' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo ' WS-01. 관리자 콘솔 관리 ' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶ 점검기준 ' >> $OUTFILE
echo  '- 디폴트 포트인 8080또는 80포트로 비인가자가 관리자페이지 열람 시 취약' >> $OUTFILE
echo '' >> $OUTFILE
result1_1=''
echo '▶시스템 현황'  >> $OUTFILE
if [ "$version" = "6" ]; then
	server_path="$tomcat"
else
	if [ -d "$tomcat"/server ]; then
		server_path="$tomcat"/server
	else
		server_path="$tomcat"
	fi
fi
if [ \( `ls "$server_path"/webapps |grep -i admin|wc -l` -ge 1 \) -o \( `ls "$server_path/webapps"|grep -i manager|wc -l` -ge 1 \) ]; then
	echo "| $server_path/webapps | " >> $OUTFILE
	ls -l "$server_path"/webapps | grep '^d' >> $OUTFILE
	admin=0
	#echo "version: $version"
	if [ `echo $version | awk -F. '{print $1}'` -eq 4 ]; then
		admin_path="$tomcat/webapps/admin.xml"
	else
		admin_path="$conf/Catalina/localhost/admin.xml" 
	fi
	#echo "admin_path = $admin_path"
	if [ -f "$admin_path" ]
		then
		admin_docbase=`grep -i docbase "$admin_path" | awk -F= '{print $2}'`
		if [ "$admin_docbase" != "" ]; then
			echo '| admin docbase |' >> $OUTFILE
			echo "$admin_docbase" >> $OUTFILE
		fi
		echo ' '>> $OUTFILE
		ls -l "$tomcat/webapps/ROOT" | grep admin >> $OUTFILE
		admin=1;
	fi
	echo '' >> $OUTFILE
	manager=0
	if [ `echo $version | awk -F. '{print $1}'` -eq 4 ]; then
		manager_path="$tomcat/webapps/manager.xml"
	else
		manager_path="$conf/Catalina/localhost/manager.xml"
	fi
	#echo "manager_path = $manager_path"
	if [ -f "$manager_path" ]
		then
		manager_docbase=`grep -i docbase "$manager_path" | awk -F= '{print $2}'`
		if [ "$manager_docbase" != "" ]; then
			echo '| manager docbase |' >> $OUTFILE
			echo "$manager_docbase" >> $OUTFILE
		fi
		echo '' >> $OUTFILE
		ls -l "$tomcat/webapps/ROOT" | grep manager >> $OUTFILE
		echo '' >> $OUTFILE
		manager=1;
	elif [ -d "$tomcat/webapps/manager" ]; then
		manager=1;
	fi
else
	echo 'admin 혹은 Manager 페이지가 존재하지 않음' >> $OUTFILE
	result1_1='Good'
fi
echo '' >> $OUTFILE


#echo "[DEBUG_tomcat] "$tomcat
#echo "[DEBUG_admin_path] "$admin_path
#echo "[DEBUG_admin_docbase] "$admin_docbase
#echo "[DEBUG_manager_path] "$manager_path
#echo "[DEBUG_manager_docbase] "$manager_docbase
#echo "[DEBUG manager] "$manager
#echo "[DEBUG admin] "$admin
#echo "[DEBUG port] "$port



if [ `cat "$conf/server.xml" | sed 's/^ */ /'| grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i 'Connector port' | wc -l` -ge 1 ]; then
	echo '| Tomcat 포트 |' >> $OUTFILE
	count=0
	cat $conf/server.xml | sed 's/^ */ /'| grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' |grep -i 'Connector port' | grep -i -v 'https\|ssl\|debug' | grep -i 'http' > $PORTFILE
	echo -n "Tomcat port = " >> $OUTFILE
	while read line;
		do 
		
		#echo "[DEBUG line] $line"
		if [ "$port" != "" ]; then
			echo -n "," >> $OUTFILE
		
		fi
		
		port=`echo $line | awk '{print $2}' | awk -F= '{print $2}' |tr -d '\"'`;
		if [ "$port" != "" ]; then count=`expr $count + 1`
			echo -n "${port}" >> $OUTFILE
		fi
		
		done < $PORTFILE
		
		
		
	if [ \( "$port" != "" \) -o \( $count -ge 1 \) ]; then
		echo " from "$tomcat"/conf/server.xml" >> $OUTFILE
	fi
	if [ \( "$port" != "" \) -o \( $count -ge 1 \) ]; then
		file=`ls "$tomcat"/logs/catalina.*.log | tail -1`
		port=`cat "$file" | grep Starting | grep http | tail -1 | sed -e 's/\(.*\)\-\(.*\)/\1=\2/' |tr -d '\"[]' | awk -F = '{print $2}'`
		echo "Tomcat port = $port from log" >> $OUTFILE
	fi
	if [ \( "$port" = "" \) -a \( $count -eq 0 \) ]; then
		echo ' Tomcat 접속포트를 알 수없음 ' >> $OUTFILE
		result1_1='-'
	fi
else
	echo '| Tomcat 포트 |' >> $OUTFILE
	port=`cat $conf/server.xml | sed 's/^ */ /'| grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep port= | awk -F'port=' 'BEGIN {IGNORECASE=1} !/https|ssl|debug/ {print $2}' | sed -e s'/"\([0-9]*\)".*/\1/'`
	echo "Tomcat port = $port (Connector Port가 아닌 다른 포트)" >> $OUTFILE
	if [ "$port" = "" ]; then
		echo 'Tomcat 접속포트를 알 수 없음' >> $OUTFILE
		result1_1='-'
	fi
fi
echo '' >> $OUTFILE
#관리자 페이지 접속 시도   
if [ "$port" = "" ]; then
	port=8080;
fi
if [ "$result1_1" = "" ]; then
	if [ $admin -eq 1 ];then
		if [ \( "$os" = "WindowsNT" \) -o \( "$os" = "Linux" \) ]; then
			wget --timeout=2 --tries=1 -o $TMPFILE http://127.0.0.1:$port/admin
			cat "$TMPFILE" >> $OUTFILE
			if [ `cat $TMPFILE | grep "ERROR 404\|401 Unauthorized" | wc -l` -gt 0 ]; then
				aresult1_1='Good'
			else
				aresult1_1='Vulnerability'
			fi
		elif [ `which wget |grep ^/ | wc -l` -eq 1 ]; then
			wget --timeout=2 --tries=1 -o $TMPFILE http://127.0.0.1:$port/admin
			cat $TMPFILE >> $OUTFILE
			if [ `cat $TMPFILE | grep "ERROR 404\|401 Unauthorized" | wc -l` -gt 0 ]; then
				aresult1_1='Good'
			else
				aresult1_1='Vulnerability'
			fi
		else
			echo "GET /admin HTTP/1.0\n\n" | telnet localhost $port &> $TMPFILE
			cat $TMPFILE >> $OUTFILE
		fi
	else
		aresult1_1='Good'
	fi
	echo '' >> $OUTFILE
	if [ $manager -eq 1 ]; then
	
		if [ \( `uname` = "WindowsNT" \) -o \( "$os" = "Linux" \) ]; then
			wget --timeout=2 --tries=1 -o $TMPFILE http://127.0.0.1:8080/manager
			cat "$TMPFILE" >> $OUTFILE
			if [ `cat $TMPFILE | grep "ERROR 404\|401 Unauthorized" | wc -l` -gt 0 ]; then
				mresult1_1='Good'
			else
				mresult1_1='Vulnerability'
			fi
		elif [ `which wget | grep ^/ | wc -l` -eq 1 ]; then
			wget --timeout=2 --tries=1 -o $TMPFILE http://127.0.0.1:8080/manager
			cat "$TMPFILE" >> $OUTFILE
			if [ `cat $TMPFILE | grep "ERROR 404\|401 Unauthorized" | wc -l` -gt 0 ]; then
				mresult1_1='Good'
			else
				mresult1_1='Vulnerability'
			fi
		else
			echo " GET /manager HTTP/1.0\n\n" | telnet localhost $port &> $TMPFILE; cat $TMPFILE >> $OUTFILE
		fi
	else
		mresult1_1='Good'
	fi
	if [ \( "$aresult1_1" = "Vulnerability" \) -o \( "$mresult1_1" = "Vulnerability" \) ]; then
		result1_1='Vulnerability'
	elif [ \( "$aresult1_1" = "Good" \) -o \( "$mresult1_1" = "Good" \) ]; then
		result1_1='Good'
	fi
fi
echo '' >> $OUTFILE
if [ "$result1_1" = "" ]; then
	result1_1='-'
elif [ "$result1_1" = 'Vulnerability' ]; then
	result1_1='취약'
else 
	result1_1='양호'
fi
echo '' >> $OUTFILE
echo '★ WS-01. 결과 : ' $result1_1 >> $OUTFILE
echo '★ WS-01. 결과 : ' $result1_1 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
echo  ' [DONE]'
if [ "$result1_1" = "-" ]; then
	echo '[수동 방법]' >> $OUTFILE
	echo '(예 1) telnet 127.0.0.1 8080 으로 접속 후 GET http://127.0.0.1/admin/ HTTP/1.0를 요청 시 200OK가 나올 경우 취약' >> $OUTFILE
	echo '(예 2) telnet 127.0.0.1 8080 으로 접속 후 GET http://127.0.0.1/manager/ HTTP/1.0을 요청 시 200OK가 나올 경우 취약' >> $OUTFILE
fi
echo '' >> $OUTFILE
}
TOMCAT_02(){
echo -n '[ WS-02. 관리자 계정명 변경 ] ============================================================' 
echo '=============================================================================================' >> $OUTFILE
echo ' WS-02. 관리자 계정명 변경 ' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo 'admin, manager, tomcat Role이 존재하는지 해당 Role에 부여된 계정명이 admin이나 공격자가 유추하기 쉬운 계정명이면 취약 해당 Role이 존재하지 않으면 양호' >> $OUTFILE
echo '' >> $OUTFILE
echo '▶시스템 현황' >> $OUTFILE 
cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i '<.*name.*>'  >> $OUTFILE
echo ''  >> $OUTFILE
if [ \( `cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i rolename | grep admin | wc -l` -ge 1 \) -o  \
	 \( `cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i rolename | grep manager | wc -l` -ge 1 \) -o \
	 \( `cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i rolename | grep tomcat | wc -l` -ge 1 \) -o \
	 \( `cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i username | awk '{print $2}' | grep \"admin\" | wc -l` -ge 1 \) -o \
	 \( `cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i username | awk '{print $2}' | grep \"manager\" | wc -l` -ge 1 \) -o \
	 \( `cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | grep -i username | awk '{print $2}' | grep \"tomcat\" | wc -l` -ge 1 \) ]
	then
	 result12=1
	 result1_2='Vulnerability'
else
		result1_2='Good'
		result12=0
fi
	echo ' [DONE]'
if [ "$result1_2" = "Vulnerability" ]; then
	result1_2='취약'
else
	result1_2='양호'
fi
echo '' >> $OUTFILE
echo '★ WS-02. 결과 : ' $result1_2 >> $OUTFILE
echo '★ WS-02. 결과 : ' $result1_2 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_03(){
echo -n '[ WS-03. 관리자 패스워드 관리 ] ==========================================================' 
echo '=============================================================================================' >> $OUTFILE
echo ' WS-03. 관리자 패스워드 관리 ' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo 'admin, manager Role에 부여된 계정에 대한 패스워드가 영/수/특문 혼용 9자리이상으로 설정되어 있지 않거나 유추하기 쉬운 경우 취약'  >> $OUTFILE
echo '▶시스템 현황' >> $OUTFILE
cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g'|grep -i name  >> $OUTFILE
echo ''  >> $OUTFILE
count=`cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g'| awk 'BEGIN {IGNORECASE=1}/username|password/ {print $0}' | wc -l`
count=`expr $count`
result1_3='Good'
until [ $count -eq 0 ];
do
	#echo "DEBUG: LINE: [$count]"
	#cat "$conf"/tomcat-users.xml | awk '/username|password/' | tr -d '\"' | grep -n "" | grep "$count:"
	user=`for line in \`cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | awk '/username|password/' | tr -d '\"' | grep -n "" | grep "${count}:" | sed -e 's/\(.*\)\=\(.*\)/\1=\2/'\`; do echo $line | grep username | awk -F= '{print $2}';done`
    pass=`for line in \`cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | awk '/username|password/' | tr -d '\"' | grep -n "" | grep "${count}:" | sed -e 's/\(.*\)\=\(.*\)/\1=\2/'\`; do echo $line | grep password | awk -F= '{print $2}';done`
    roles=`for line in \`cat "$conf"/tomcat-users.xml | sed 's/^ */ /' | grep -v '^ *$' | tr -d '\n' | sed 's/<!--/\n/g' | sed 's/.*-->/\n/g' | sed 's/> </>\n</g' | grep -v '^ *$' | sed 's/^ *</</g' | awk '/username|password/' | tr -d '\"' | grep -n "" | grep "${count}:" | sed -e 's/\(.*\)\=\(.*\)/\1=\2/'\`; do echo $line | grep roles | tr -d '/>' | awk -F= '{print $2}';done`
	#echo "DEBUG: user=$user, pass=$pass roles=$roles"
	
	passwd_check='false'
	if [ \( `echo "$pass" | grep '[a-zA-Z]' | wc -l` -eq 1 \) -a \
		\( `echo "$pass" | grep '[0-9]'| wc -l` -eq 1 \) -a \
		\( `echo "$pass" | grep '[!,@,#,$,%,^,&,*,?,_,~]'| wc -l` -eq 1 \) ]; then
		passwd_check='true'
	fi
	
	
    if [ \( "$user" = "$pass" \) -o \( `echo "$pass" | wc -c` -lt 9 \) -o \( "$passwd_check" = "false" \) ]; then
		if [ `echo "$roles" | grep 'admin\|manager\|tomcat' | wc -l` -eq 1 ]; then
			result1_3='Vulnerability'
		fi
    fi
    count=`expr $count - 1`
done
echo ' [DONE]'
if [ "$result1_3" = "Vulnerability" ]; then
	result1_3='취약' 
else
	result1_3='양호'
fi
echo '★ WS-03. 결과 : ' $result1_3 >> $OUTFILE
echo '★ WS-03. 결과 : ' $result1_3 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_04(){
echo -n '[ WS-04. 패스워드 파일 관리 ]============================================================='
echo '=============================================================================================' >> $OUTFILE
echo ' WS-04. 패스워드 파일 관리 ' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo '해당파일의 퍼미션이 640이하인지 확인, admin, manager Role이 존재하지 않으면 양호'  >> $OUTFILE
echo '▶시스템 현황' >> $OUTFILE
os=`uname`
if [ "$os" = "WindowsNT" ]; then
	cacls "$conf"/tomcat-users.xml >> $OUTFILE
	result1_4='Good'
	if [ `cacls "$conf"/tomcat-users.xml |grep -i Everyone | grep "F" | wc -l` -gt 0 ]; then
		result1_4='Vulnerability'
	fi
else
	if [ $result12 -eq 1 ]
		then
		if [ `ls -l "$conf"| grep tomcat-users.xml | grep '^...-.-----'|wc -l` -eq 1 ]
			then 
			ls -al "$conf"|grep tomcat-users.xml >> $OUTFILE
			result1_4='Good'
		else
			ls -al "$conf"|grep tomcat-users.xml >> $OUTFILE
			result1_4='Vulnerability'
		fi
	else
		echo 'admin, manager Role이 존재하지 않음. ' >> $OUTFILE
		echo '' >> $OUTFILE
		echo '| tomcat-users.xml 퍼미션 |' >> $OUTFILE
		ls -al $conf | grep tomcat-users.xml >> $OUTFILE
		result1_4='Good'
	fi
fi
echo ' [DONE]'
if [ "$result1_4" = "Vulnerability" ]; then
	result1_4='취약'
else
	result1_4='양호'
fi
echo ''>> $OUTFILE
echo '★ WS-04. 결과 : ' $result1_4 >> $OUTFILE
echo '★ WS-04. 결과 : ' $result1_4 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_05(){
echo -n '[ WS-05. 디렉터리 쓰기 권한 관리 ] ======================================================='
echo '=============================================================================================' >> $OUTFILE
echo ' WS-05. 디렉터리 쓰기 권한 관리 ' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo 'docbase, appBase의 경로 확인 후 해당 디렉터리에 755이하의 퍼미션이 부여되어 있지 않으면 취약'  >> $OUTFILE
echo '▶시스템 현황' >> $OUTFILE
#cat $conf/server.xml |grep docBase >> $OUTFILE
#cat $conf/server.xml |grep appBase >> $OUTFILE
docbase=`cat "$conf"/server.xml |grep docBase |awk -F'Base' '{print $2}'|awk -F'"' '{print $2}'`
appbase=`cat "$conf"/server.xml |grep appBase |awk -F'Base' '{print $2}'|awk -F'"' '{print $2}'`
if [ "$appbase" = "" ]; then
	appbase=${tomcat}/webapps
else
	appbase=${tomcat}/$appbase
fi

if [ "$docbase" = "" ]; then
	if [ "$appbase" = "" ]; then
		docbase=${tomcat}/webapps/ROOT
	else
		docbase=${appbase}/ROOT
	fi
fi
echo "| DocBase: $docbase | " >> $OUTFILE
dresult2_1='Good'
if [ -d "$docbase" ]; then
	# echo "[DEBUG] $docbase"
	os=`uname`
	if [ "$os" = "WindowsNT" ]; then
		if [ `ls -ld "$docbase"|wc -l` -ge 1 ]; then
			cacls "$docbase" >> $OUTFILE
			if [ `cacls "$docbase" | grep -i Everyone |grep "F" | wc -l` -gt 0 ]; then 
				dresult2_1='Vulnerability'
			fi
		fi
	else
		ls -al "$docbase" | grep -v '^합계\|^total' >> $OUTFILE
		ls_dir_count=`ls -al "$docbase" | grep '^d' | grep -v '\.\.$' | wc -l`
		ls_dir_perm_count=`ls -al "$docbase" | grep '^d' | grep -v '\.\.$' | grep '^d....-..-.' | wc -l`
		
		
		if [ $ls_dir_count = $ls_dir_perm_count ]; then
			dresult2_1='Good'
		else
			dresult2_1='Vulnerability'
		fi
	fi
else
	echo "$docbase 경로에 디렉터리가가 없습니다." >> $OUTFILE
	dresult2_1='Good'
fi
echo '--------------------------------------------------------------------------------------------' >> $OUTFILE
if [ "$dresult2_1" = "Good" ]; then 
	echo "DocBase : 양호 " >> $OUTFILE
else
	echo "DocBase : 취약 " >> $OUTFILE
fi
echo '' >> $OUTFILE
aresult2_1='Good'
echo "| AppBase: $appbase |" >> $OUTFILE
if [ -d "$appbase" ]; then
	# echo "[DEBUG] $appbase"
	os=`uname`
	if [ "$os" = "WindowsNT" ]; then
		if [ `ls -ld "$appbase" |wc -l` -ge 1 ]; then
			cacls "$appbase" >> $OUTFILE
			if [ `cacls "$appbase" | grep -i Everyone | grep "F" | wc -l` -gt 0 ]; then
				aresult2_1='Vulnerability'
			fi
		fi
	else
		ls -al "$appbase" | grep -v '^합계\|^total' >> $OUTFILE
		ls_dir_count=`ls -al "$appbase" | grep '^d' | grep -v '\.\.$' | wc -l`
		ls_dir_perm_count=`ls -al "$appbase" | grep '^d' | grep -v '\.\.$' | grep '^d....-..-.' | wc -l`
		
		
		if [ $ls_dir_count = $ls_dir_perm_count ]; then
			
			aresult2_1='Good'
		else
			aresult2_1='Vulnerability'
		fi
	fi
else
	echo "$appbase 경로에 디렉터리가가 없습니다." >> $OUTFILE
	aresult2_1='Good'
fi
echo '---------------------------------------------------------------------------------------------' >> $OUTFILE
if [ "$aresult2_1" = "Good" ]; then
	echo "AppBase : 양호 " >> $OUTFILE
else
	echo "AppBase : 취약 " >> $OUTFILE
fi
echo ' [DONE]'
if [ \( $dresult2_1 = 'Vulnerability' \) -o \( $aresult2_1 = 'Vulnerability' \) ]
	then
	result2_1='취약'
else
	result2_1='양호'
fi
echo '' >> $OUTFILE
echo '★ WS-05. 결과 : ' $result2_1 >> $OUTFILE
echo '★ WS-05. 결과 : ' $result2_1 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_06(){
echo -n '[ WS-06. 소스/설정파일 권한 관리 ]========================================================' 
echo '=============================================================================================' >> $OUTFILE
echo ' WS-06. 소스/설정파일 권한 관리 ' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo 'docBase, appBase의 경로 확인 후 해당 소스에 644이하의 퍼미션이 부여되어 있지 않으면 취약 '  >> $OUTFILE
echo 'Tomcat_Home/conf 디렉터리내부의 설정파일 server.xml에 640 이하의 퍼미션이 부여되어 있지 않으면 취약' >> $OUTFILE
echo '▶시스템 현황' >> $OUTFILE
echo '| 설정 파일 (*.xml, *.properties, *.policy) |' >> $OUTFILE
os=`uname`
cresult2_2='Good'
if [ "$os" = "WindowsNT" ]; then
	for config in server.xml context.xml web.xml;
	do
		if [ -f "$conf/$config" ]; then
			cacls "$conf/$config" >> $OUTFILE

			if [ `cacls "$conf"/$config | grep -i "Everyone" | grep "F" | wc -l` -gt 0 ]; then 
				cresult2_2='Vulnerability'
			fi
		fi
	done
	echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
	if [ "$cresult2_2" = 'Good' ]; then
		echo '설정 파일 권한 관리 = 양호' >> $OUTFILE
	else
		echo '설정 파일 권한 관리 = 취약' >> $OUTFILE
	fi
else
	ls -al "$conf" | grep -v tomcat-users.xml | grep -v '^d' | grep -v '^합계\|^total' >> $OUTFILE
	echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
	
	ls_file_perm_count=`ls -l "$conf" | grep -v tomcat-users.xml | grep -v '^d' | grep -v '^합계\|^total'|grep '^...--.----'|wc -l`
	ls_file_count=`ls -l "$conf" | grep -v tomcat-users.xml | grep -v '^d' | grep -v '^합계\|^total'|wc -l`
	
	if [ $ls_file_perm_count = $ls_file_count ] 
		then
		cresult2_2='Good'
		echo '설정 파일 권한관리 = 양호' >> $OUTFILE
	else
		cresult2_2='Vulnerability'
		echo '설정 파일 권한관리 = 취약' >> $OUTFILE
	fi
fi
echo '' >> $OUTFILE
echo "| docbase: $docbase |" >> $OUTFILE
dresult2_2='Good'
if [ -d "$docbase" ]; then
	ls -al "$docbase" |grep -v '^합계\|^total' >> $OUTFILE
	echo '' >> $OUTFILE
	os=`uname`
	if [ "$os" = "WindowsNT" ]; then
		cacls "$docbase" >> $OUTFILE
		echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
		if [ `cacls "$docbase" |grep Everyone | grep "F" | wc -l` -gt 0 ];
			then
			dresult2_2='Vulnerability'
			echo 'docBase 소스 파일 권한관리 = 취약 ' >> $OUTFILE
		else
			dresult2_2='Good'
			echo 'docBase 소스 파일 권한관리 = 양호' >> $OUTFILE
		fi
	else
		echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
		
		ls_file_perm_count=`ls -l "$docbase" | grep -v '^d' | grep -v '^합계\|^total' | grep '^...-.--.--' | wc -l`
		ls_file_count=`ls -l "$docbase" | grep -v '^d' | grep -v '^합계\|^total'| wc -l`
		
		if [ $ls_file_perm_count = $ls_file_count ]; then 
			dresult2_2='Good'
			echo 'docBase 소스 파일 권한관리 = 양호' >> $OUTFILE
		else
			dresult2_2='Vulnerability'
			echo 'docBase 소스 파일 권한관리 = 취약' >> $OUTFILE
		fi
		echo '' >> $OUTFILE
	fi
else
	echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
	dresult2_2='Good'
	echo 'docBase 소스 파일 권한관리 = 양호' >> $OUTFILE
fi 
echo ' '>> $OUTFILE
echo "| appbase: $appbase | " >> $OUTFILE
aresult2_2='Good'
if [ -d "$appbase" ]; then
	ls -Rl $appbase | grep -v '^d' | grep -v '^합계\|^total' >> $SOURCELIST
	echo '' >> $OUTFILE
	
	os=`uname`
	if [ "$os" = "WindowsNT" ]; then
		cacls "$appbase" >> $OUTFILE
		echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
		if [ `cacls "$appbase" | grep Everyone | grep "F" | wc -l` -gt 0 ];
			then
			aresult2_2='Vulnerability' 
			echo 'appBase 소스 파일 권한관리 = 취약' >> $OUTFILE
		else
			aresult2_2='Good'
			echo 'appBase 소스 파일 권한관리 = 양호' >> $OUTFILE
		fi
	else
		source_all_list=`ls -Rl "$appbase" | grep -v '^d' | grep -v '^합계\|^total' | grep -v '^$' | grep -v '^/' | wc -l`
		source_perm_list=`ls -Rl "$appbase" | grep -v '^d' | grep -v '^합계\|^total' | grep '...-.--.--' | wc -l`
		#source_no_perm_list=`ls -Rl "$appbase" | grep -v '^d' | grep -v '^합계\|^total' | grep -v '...-.--.--'`
		
		
		if [ $source_all_list = $source_perm_list ]; then
			aresult2_2='Good'
			echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
			echo 'appBase 소스 파일 권한관리 = 양호' >> $OUTFILE
		else
			aresult2_2='Vulnerability'
			
			ls -Rl "$appbase" | grep -v '^d' | grep -v '^합계\|^total' | grep -v '...-.--.--' >> $OUTFILE
			echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
			echo 'appBase 소스 파일 권한관리 = 취약' >> $OUTFILE
		fi
	fi
else
	echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
	aresult2_2='Good'
	echo 'appBase 소스 파일 권한관리 = 양호' >> $OUTFILE
fi
if [ \( $cresult2_2 = 'Vulnerability' \) -o \( $dresult2_2 = 'Vulnerability' \) -o \( $aresult2_2 = 'Vulnerability' \) ]
	then
	result2_2='Vulnerability'
else
	result2_2='Good'
fi
echo ' [DONE]'
if [ $result2_2 = 'Vulnerability' ]; then 
	result2_2='취약' 
else
	result2_2='양호'
fi
echo '' >> $OUTFILE
echo '★ WS-06. 결과 : ' $result2_2 >> $OUTFILE
echo '★ WS-06. 결과 : ' $result2_2 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_07(){
echo -n '[ WS-07. 디렉터리 검색 기능 제거 ]========================================================'
echo '=============================================================================================' >> $OUTFILE
echo ' WS-07. 디렉터리 검색 기능 제거' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo 'web.xml내부의 listing 설정이 true로 설정되어있으면 취약 '  >> $OUTFILE
echo '' >> $OUTFILE
echo '▶시스템 현황' >> $OUTFILE
echo "| $conf/web.xml |" >> $OUTFILE
mcount=`cat "$conf"/web.xml | grep -v '!--' | grep -n '' | grep listing | awk -F':' '{print $1}'`
mcount=`expr $mcount + 1`
#mcoumt=$IImcount+1))
cat "$conf"/web.xml | grep -v '!--' | grep -n ' ' | grep listing | awk -F':' '{print $2}' >> $OUTFILE
cat "$conf"/web.xml | grep -v '!--' | grep -n ' ' | grep $mcount | head -1 | awk -F':' '{print $2}' >> $OUTFILE
lis1=`cat "$conf"/web.xml|grep -v '!--'|grep -n ' ' | grep $mcount | head -1 | awk -F':' '{print $2}'|awk -F'>' '{print $2}'|awk -F'<' '{print $1}'`
#echo [DEBUG] lis1="$lis1"
echo '--------------------------------------------------------------------------------------------' >> $OUTFILE
if [ "$lis1" = "true" ]; then
	lis1_result='Vulnerability'
	echo "$conf/web.xml : 취약 " >> $OUTFILE
else
	
	echo "$conf/web.xml : 양호 " >> $OUTFILE
	if [ "$lis1" = "false" ]; then
		lis1_result='Good'
	fi
fi
echo '' >> $OUTFILE
#bcount=`ps -ef | grep -i tomcat |awk -F'base' '{print $2}' | awk '{print $1}' | awk -F'=' '{print $2}' | grep / | wc -l`
#conf1=$base/conf
#conf2=$base/conf
#conf3=$base/conf
#conf4=$base/conf
#conf5=$base/conf

lis2_result='Good'

if [ -f "$docbase"/WEB-INF/web.xml ]
	then
	echo '' >> $OUTFILE
	dcount=`cat "$docbase"/WEB-INF/web.xml|grep -v '!--'|grep -n ' '|grep listing|awk -F':' '{printf $1}'`
	if [ "$dcount" != "" ]; then
		dcount=`expr $dcount + 1`
		echo '| DocBase 디렉터리 검색 |' >> $OUTFILE

		if [ `cat "$docbase"/WEB-INF/web.xml|grep -v '!--'|grep -n ' ' |grep listing|awk -F':' '{print $1}'|wc -l` -eq 1 ]
			then
			lis2=`cat "$docbase"/WEB-INF/web.xml|grep -v '!--'|grep -n ''|grep $dcount|head -1|awk -F':' '{print$2}' |awk -F'>' '{print $2}'|awk -F'>' '{print $2}'|awk -F'<' '{print $1}'`
			cat "$docbase"/WEB-INF/web.xml|grep -v '!--'|grep -n ' ' |grep listing|awk -F':' '{print $2}' >> $OUTFILE
			cat "$docbase"/WEB-INF/web.xml|grep -v '!--'|grep -n ' '|grep $dcount|head -1|awk -F':' '{print $2}' >> $OUTFILE
		fi
		#echo "[DEBUG]: $lis2"
		echo '------------------------------------------------------------------------------' >> $OUTFILE
		if [ "$lis2" = "true" ]; then
			echo "$docbase"/WEB-INF/web.xml " : 취약 " >> $OUTFILE
			lis2_result='Vulnerability'
		else
			echo "$docbase"/WEB-INF/web.xml " : 양호 " >> $OUTFILE
			if [ "$lis2" = "false" ]; then
				lis2_result='Good'
			fi
		fi
	fi
else
	lis2_result='Good'
fi

#echo "[DEBUG] appbase=$appbase"
lis3_result='Good'
for appName in `ls -l "$appbase" | grep "^d" | awk '{print $9}'`;
do
#echo "[DEBUG] appName=$appName"
if [ -f "$appbase"/"$appName"/WEB-INF/web.xml ]
	then
	acount=`grep -v '!--' "$appbase"/"$appName"/WEB-INF/web.xml|grep -n ' '|grep listing|awk -F':' '{print $1}'`
	if [ "$acount" != "" ]; then
		acount=`expr $acount + 1`
		#acount=$((acount+1))
		echo '' >> $OUTFILE
		echo "| Application: $appName |" >> $OUTFILE

		if [ `grep -v '!--' "$appbase"/"$appName"/WEB-INF/web.xml|grep -n ' '|grep listing|awk -F':' '{print $1}'|wc -l` -eq 1 ] 
			then
			lis3=`grep -v '!--' "$appbase"/"$appName"/WEB-INF/web.xml|grep -n ' '|grep $acount|head -1|awk -F':' '{print $2}'|awk -F'>' '{print $2}' |awk -F'<' '{print $1}'`
			grep -v '!--' "$appbase"/"$appName"/WEB-INF/web.xml|grep -n ' '|grep listing|awk -F':' '{print $2}' >> $OUTFILE
			grep -v '!--' "$appbase"/"$appName"/WEB-INF/web.xml|grep -n ' '|grep $acount|head -1|awk -F':' '{print $2}' >> $OUTFILE
		fi
		#echo "[DEBUG]: lis3=$lis3"
		echo '-----------------------------------------------------------------------------' >> $OUTFILE
		if [ "$lis3" = "true" ]; then
			echo "$appbase"/"$appName"/WEB-INF/web.xml : 취약 >> $OUTFILE
			lis3_result='Vulnerability'
		else
			echo "$appbase"/"$appName"/WEB-INF/web.xml : 양호 >> $OUTFILE
			if [ \( "$lis3" = "false" \) -a \( "$lis3_result" != "Vulnerability" \) ]; then
				lis3_result='Good'
			fi
		fi
		
	fi
else
	if [ "$lis3_result" != "Vulnerability" ]; then
		lis3_result='Good'
	fi
fi
done
echo ' [DONE]'
if [ \( "$lis1_result" = "Vulnerability" \) -o \( "$lis2_result" = "Vulnerability" \) -o \( "$lis3_result" = "Vulnerability" \) ]; then
	result2_3='취약'
else
	result2_3='양호'
fi
echo '' >> $OUTFILE
echo '★ WS-07. 결과 : ' $result2_3 >> $OUTFILE
echo '★ WS-07. 결과 : ' $result2_3 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------'  >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_08(){
echo -n '[ WS-08. 로깅 디렉터리/파일 권한 관리 ] =================================================='
echo '=============================================================================================' >> $OUTFILE
echo ' WS-08. 로깅 디렉터리/파일 권한 관리 ' >> $OUTFILE
echo '============================================================================================='  >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo 'Access Log의 경로 확인 후 해당 디렉터리 퍼미션이 750이하, 로그파일의 퍼미션 640이하로 부여되어있지 않으면 취약'  >> $OUTFILE
echo '' >> $OUTFILE
echo '▶시스템 현황' >> $OUTFILE
#cat $conf/server.xml|grep '!--'|grep AccessLog >> $OUTFILE
lcount=0
lcount=`cat "$conf"/server.xml|grep -v '!--'|grep -n ' '|grep AccessLog|awk -F':' '{print $1}' | head -1`
lcount=`expr $lcount + 1`
#lcount=$((lcount+1))
#cat $conf/server.xml|grep -v '!--'|grep -n ' '|grep AccessLog|awk -F':' {print $2}' >> $OUTFILE
#cat $conf/server.xml|grep -v '!--'|grep -n ' '|grep "${lcount}:"|head -1|awk -F':' {print $2}' >> $OUTFILE

#log=`cat "$conf"/server.xml|grep -v '!--'|grep -n ' '|grep $lcount|head -1|awk -F'"''{print $2}'`
for line in `grep AccessLog "$conf"/server.xml | sed -e 's/\(.*\)\=\(.*\)/\1=\2/'`;
do
	logd=`echo $line | grep directory | awk -F= '{print $2}' | tr -d '\"'`;
done

if [ "$logd" = "" ]; then
	log="$tomcat"/logs
else
	log="$tomcat"/$logd
fi
#echo "[DEBUG] log directory full path = ["$log"]"

#echo '' >> $OUTFILE
#echo "| LOG 디렉터리 : "$log" |" >> $OUTFILE
#<!-- 




os=`uname`
if [ "$os" = "WindowsNT" ]; then
	cacls "$log" >> $OUTFILE
	if [ `cacls "$log" | grep -i "Everyone" | grep "F" | wc -l` -gt 0 ]; then
		result2_4='Vulnerability'
		
	else
		result2_4='Good'
	fi
	
else

	echo "로그 디렉터리 : "$log >> $OUTFILE
	ls -al "$log" >> $OUTFILE
	echo '' >> $OUTFILE
	
	if [ \( `ls -ld "$log" | grep "d....-.---" | wc -l` -eq 1 \) ]; then
		result2_4='Good'
	else
		echo $log" 디렉터리의 권한 관리가 필요합니다." >> $OUTFILE
		result2_4='Vulnerability'
	fi
	
	ls_perm_count=`ls -l $log | grep '...-.-----' |  wc -l`
	ls_count=`ls -l $log | grep '^-' | wc -l`
	
	#echo "[DEBUG]"$ls_perm_count $ls_count
	
	if [ "$ls_perm_count" = "$ls_count" ]; then
		result2_4='Good'
	else
		echo "내부 로그 파일의 권한 관리가 필요합니다." >> $OUTFILE
			result2_4='Vulnerability'
	fi
fi


#-->
echo ' [DONE]'
if [ "$result2_4" = "Vulnerability" ]; then
	result2_4='취약'
else
	result2_4='양호'
fi
echo '' >> $OUTFILE
echo '★ WS-08. 결과 : ' $result2_4 >> $OUTFILE
echo '★ WS-08. 결과 : ' $result2_4 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------' >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_09(){
echo -n '[ WS-09. 에러 메시지 관리 ] =============================================================='
echo '=============================================================================================' >> $OUTFILE
echo ' WS-09. 에러 메시지 관리'   >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶점검기준' >> $OUTFILE
echo '400,401,403,404,500에러코드에 대하여 서버정보를 포함하지 않고 에러코드가 구분되지 않는 -잘못된 요청입니다-와 같은 일원화된 에러페이지를 생성하여 지정하였는지 확인' >> $OUTFILE
echo '' >> $OUTFILE
echo '▶ 시스템 현황' >> $OUTFILE

#echo [DEBUG docbase] $docbase
#echo [DEBUG appbase] $appbase


#echo '| $TOMCAT_HOME/conf/web.xml |' >> $OUTFILE
if [ -f "$conf"/web.xml ]; then

	echo '' >> $OUTFILE
	echo '| Conf 에러페이지 |' >> $OUTFILE
	echo '========== '$conf'/web.xml ==========' >> $OUTFILE
	echo '' >> $OUTFILE
	if [ `cat "$conf"/web.xml|grep -v '!--' | grep 'error-code' | wc -l` -eq 0 ]; then
		echo $conf'/web.xml 파일의 에러페이지 설정이 안되어 있음' >> $OUTFILE
		err1='Vulnerability'
	else
		cat "$conf"/web.xml | grep -v '!--' | grep 'error-code' | tr -d ' ' >> $OUTFILE
		if [ \( `cat "$conf"/web.xml|grep -v '!--' | grep 'error-code' | grep 400 | wc -l` -eq 0 \) -o \
			\( `cat "$conf"/web.xml|grep -v '!--' | grep 'error-code' | grep 401 | wc -l` -eq 0 \) -o \
			\( `cat "$conf"/web.xml|grep -v '!--' | grep 'error-code' | grep 403 | wc -l` -eq 0 \) -o \
			\( `cat "$conf"/web.xml|grep -v '!--' | grep 'error-code' | grep 404 | wc -l` -eq 0 \) -o \
			\( `cat "$conf"/web.xml|grep -v '!--' | grep 'error-code' | grep 500 | wc -l` -eq 0 \) ]; then
			echo '' >> $OUTFILE
			echo $conf'/web.xml 파일의 에러페이지 설정이 안되어 있음' >> $OUTFILE
			err1='Vulnerability'
		else
			err1='Good'
		fi
	fi
else
	echo "해당 파일[$conf/web.xml]이 존재하지 않음" >> $OUTFILE
	err1='NA'
fi
echo '=============================================================================================' >> $OUTFILE
echo '' >> $OUTFILE
err2='NA'
err3='NA'

#err1='NA'

if [ "$err1" != "Good" ]; then
	#echo '==================== 에러발생 시 ===================='
	#echo '개발페이지 WEB-INF 디렉터리를 못찾을 경우가 생김'
	
	if [ -f "$docbase"/WEB-INF/web.xml ]; then
		
		echo '' >> $OUTFILE
		echo '| DocBase 에러페이지 |' >> $OUTFILE
		echo '========== '$docbase'/WEB-INF/web.xml ==========' >> $OUTFILE
		echo '' >> $OUTFILE
		if [ `cat "$docbase"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | wc -l` -eq 0 ]; then
			echo $docbase'/WEB-INF/web.xml 파일의 에러페이지 설정이 안되어 있음' >> $OUTFILE
			err2='Vulnerability'
		else
			cat "$docbase"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | tr -d ' ' >> $OUTFILE
			if [ \( `cat "$docbase"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 400 | wc -l` -eq 0 \) -o \
				\( `cat "$docbase"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 401 | wc -l` -eq 0 \) -o \
				\( `cat "$docbase"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 403 | wc -l` -eq 0 \) -o \
				\( `cat "$docbase"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 404 | wc -l` -eq 0 \) -o \
				\( `cat "$docbase"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 500 | wc -l` -eq 0 \) ]; then
				echo '' >> $OUTFILE
				echo $docbase'/WEB-INF/web.xml 파일의 에러페이지 설정이 안되어 있음' >> $OUTFILE
				err2='Vulnerability'
				
			else
				err2='Good'
			fi
		fi
	else
		echo "해당 파일[$docbase/WEB-INF/web.xml]이 존재하지 않음." >> $OUTFILE
		err2='NA'
	fi
	echo '=============================================================================================' >> $OUTFILE
	echo '' >> $OUTFILE

echo '' >> $OUTFILE
echo '| AppBase 에러페이지 |' >> $OUTFILE
#<!-- 
for approot in `ls -l "$appbase" | grep "^d" | awk '{print $9}' | grep -v examples`
#for "approot" in `echo \"$appbase/*\";
do
approot="$appbase/$approot"
#echo [DEBUG] $approot
if [ -f "$approot"/WEB-INF/web.xml ]; then
	
	
	echo '========== '$approot'/WEB-INF/web.xml ==========' >> $OUTFILE
	echo '' >> $OUTFILE
	if [ `cat "$approot"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | wc -l` -eq 0 ]; then
		echo '' >> $OUTFILE
		echo $approot'/WEB-INF/web.xml 파일의 에러페이지 설정이 안되어 있음' >> $OUTFILE
		err3='Vulnerability'
		#break
	else
		cat "$approot"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | tr -d ' ' >> $OUTFILE
		if [ \( `cat "$approot"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 400 | wc -l` -eq 0 \) -o \
			\( `cat "$approot"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 401 | wc -l` -eq 0 \) -o \
			\( `cat "$approot"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 403 | wc -l` -eq 0 \) -o \
			\( `cat "$approot"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 404 | wc -l` -eq 0 \) -o \
			\( `cat "$approot"/WEB-INF/web.xml | grep -v '!--' | grep 'error-code' | grep 500 | wc -l` -eq 0 \) ]; then
			echo '' >> $OUTFILE
			echo $approot'/WEB-INF/web.xml 파일의 에러페이지 설정이 안되어 있음' >> $OUTFILE
			err3='Vulnerability'
			#break
			
		else
			if [ "$err3" != "Vulnerability" ]; then
				err3='Good'
			fi
		fi
	fi
	
else
	echo "해당 파일[$approot/WEB-INF/web.xml]이 존재하지 않음." >> $OUTFILE
	err3='NA'
fi

echo '=============================================================================================' >> $OUTFILE
echo '' >> $OUTFILE
done
#-->
fi

result2_5='Good'

if [ \( $err1 = 'NA' \) ]; then
	result2_5='NA'
	
else
	if [ \( $err1 = 'Good' \) ]; then
		result2_5='Good'
	else
		if [ \( $err2 = 'Vulnerability' \) -o \( $err3 = 'Vulnerability' \) ]; then
			result2_5='Vulnerability'
		fi
	fi

fi


#echo [DEBUG err1] $err1
#echo [DEBUG err2] $err2
#echo [DEBUG err3] $err3


if [ "$result2_5" = 'Vulnerability' ]; then
	result2_5='취약'
elif [ "$result2_5" = 'Good' ]; then
	result2_5='양호'
else
	result2_5='해당없음'
fi

echo ' [DONE]'
echo '' >> $OUTFILE
echo '★ WS-09. 결과 : ' $result2_5 >> $OUTFILE
echo '★ WS-09. 결과 : ' $result2_5 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------' >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_10(){
echo -n '[ WS-10. SAMPLE 디렉터리 삭제 ] =========================================================='
echo '=============================================================================================' >> $OUTFILE
echo ' WS-10. Sample 디렉터리 삭제' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶ 점검기준' >> $OUTFILE
echo 'example, ROOT, webdav 디렉터리는 불필요시 삭제하도록 권고' >> $OUTFILE
echo '' >> $OUTFILE
echo '▶ 시스템 현황' >> $OUTFILE
ls -al "$tomcat"/webapps | grep '^d' >> $OUTFILE

if [ \( `ls "$tomcat"/webapps | grep examples | wc -l` -eq 0 \) -a \
	\( `ls "$tomcat"/webapps | grep webdav | wc -l` -eq 0 \) -a \
	\( `ls "$tomcat"/webapps | grep ROOT | wc -l` -eq 0 \) ]; then
	result3_1='Good'
else
	echo '' >> $OUTFILE
	echo '| 취약한 디렉터리 |' >> $OUTFILE
	ls -al "$tomcat"/webapps | grep examples >> $OUTFILE
	ls -al "$tomcat"/webapps | grep webdav >> $OUTFILE
	ls -al "$tomcat"/webapps | grep ROOT >> $OUTFILE
	result3_1='Vulnerability'
fi
echo ' [DONE]'
if [ "$result3_1" = "Vulnerability" ]; then
	result3_1='취약'
else
	result3_1='양호'
fi
echo '' >> $OUTFILE
echo '★ WS-10. 결과 : ' $result3_1 >> $OUTFILE
echo '★ WS-10. 결과 : ' $result3_1 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------' >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}
TOMCAT_11(){
echo -n '[ WS-11. 최신 패치 적용 ] ================================================================'
echo '=============================================================================================' >> $OUTFILE
echo ' WS-11. 최신 패치 적용' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
echo '▶ 점검기준' >> $OUTFILE
echo '해당 버전보다 상위버전이면 양호' >> $OUTFILE
echo '' >> $OUTFILE
echo '▶ 시스템 현황' >> $OUTFILE
os=`uname`
if [ "$os" = "WindowsNT" ]; then
	shortver=`reg query "HKLM\Software\Apache Software Foundation\Tomcat" | grep [0-9] | tr -d "[]"`
	if [ "$shortver" != "" ]; then
		ver=`reg query 'HKLM\Software\Apache Software Foundation\Tomcat\'$shortver | grep -i version | awk -F " " '{print $3}'`
		if [ -z $ver ]; then
			ver="$shortver"
		fi
	else
		tomcatver=`reg query "HKLM\SYSTEM\CurrentControlSet\Services" | grep -i tomcat | tr -d "[]"`
		ver=`reg 'HKLM\SYSTEM\CurrentControlSet\Services\'$tomcatver | grep Description | gawk -F " " '{print $5}'`
	fi
else
	ver=`sh "$tomcat"/bin/catalina.sh version | grep version | awk -F':' '{print $2}' | awk -F'/' '{print $2}'`
fi
ver=${ver:-0.0.0}
echo "Tomcat Version $ver" >> $OUTFILE
ver1=`echo $ver | awk -F. '{print $1}'`
ver2=`echo $ver | awk -F. '{print $2}'`
ver3=`echo $ver | awk -F. '{print $3}'`
ver3=${ver3:-0}
#echo '==================== 에러발생 시 ===================='
#echo 'Tomcat 실행 계정으로 version.sh 파일 실행이 가능함.'
if [ $ver1 -eq 4 ]
	then
	if [ $ver2 -ge 1 ]
		then
		if [ $ver3 -ge 40 ]
			then
			result4_1='Good'
		else
			result4_1='Vulnerability'
		fi
	else
		result4_1='Vulnerability'
	fi
elif [ $ver1 -eq 5 ]; then
	if [ $ver2 -ge 5 ]; then
		if [ $ver3 -ge 36 ]; then
			result4_1='Good'
		else
			result4_1='Vulnerability'
		fi
	else
		result4_1='Vulnerability'
	fi
elif [ $ver1 -eq 6 ]; then
	if [ $ver3 -ge 43 ]; then
		result4_1='Good'
	else
		result4_1='Vulnerability'
	fi
elif [ $ver1 -eq 7 ]; then
	if [ $ver3 -ge 57 ]; then
		result4_1='Good'
	else
		result4_1='Vulnerability'
	fi

else
	if [ $ver1 -eq 8 ]; then
		result4_1='Good'
	else
		echo '버전 정보를 찾을 수 없음' >> $OUTFILE
		result4_1='Vulnerability'
	fi
fi
echo ' [DONE]'
if [ "$result4_1" = 'Vulnerability' ]; then
	result4_1='취약'
else
	result4_1='양호'
fi
echo '' >> $OUTFILE
echo '[최신 버전 (2015.1)]' >> $OUTFILE
echo 'Tomcat 8.0.x     8.0.15' >> $OUTFILE
echo 'Tomcat 7.0.x     7.0.57' >> $OUTFILE
echo 'Tomcat 6.0.x     6.0.43' >> $OUTFILE
echo 'Tomcat 5.5.x     5.5.36' >> $OUTFILE
echo 'Tomcat 4.1.x     4.1.40' >> $OUTFILE
echo ' ' >> $OUTFILE
echo '★ WS-11. 결과 : ' $result4_1 >> $OUTFILE
echo '★ WS-11. 결과 : ' $result4_1 >> $SUMMARY
echo '---------------------------------------------------------------------------------------------' >> $OUTFILE
echo '' >> $OUTFILE
echo '' >> $OUTFILE
}



TOMCAT_01
TOMCAT_02
TOMCAT_03
TOMCAT_04
TOMCAT_05
TOMCAT_06
TOMCAT_07
TOMCAT_08
TOMCAT_09
TOMCAT_10
TOMCAT_11




echo '| TOMCAT VULNERABILITY SUMMARY |' >> $OUTFILE
echo '=============================================================================================' >> $OUTFILE
if [ -f $SUMMARY ]; then
	cat $SUMMARY >> $OUTFILE
fi
#clear temporary files

rm -f $TMPFILE
rm -f $SUMMARY
rm -f $PORTFILE

echo '=============================================================================================' >> $OUTFILE
os=`uname`
if [ "$os" = "WindowsNT" ]; then
	ipconfig >> $OUTFILE
elif [ "%os" = "HP-UX" ]; then
	lanscan -v >> $OUTFILE
else
	ifconfig -a >> $OUTFILE
fi
echo '---------------------------------------------------------------------------------------------' >> $OUTFILE
echo "Terminated at `date`" >> $OUTFILE
echo '******************************************** END ********************************************'
echo "$OUTFILE 파일을 회수해 주시기 바랍니다."
echo
exit
#end script