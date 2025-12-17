#!/bin/sh
 
###########################################################################################
# 본 스크립트에 문제점을 발견시 반드시 woonglee59@gmail.com 으로 연락주시기 바랍니다.#
###########################################################################################

LANG=C
export LANG
BUILD_VER=0.1
LAST_UPDATE=2023.12

alias ls=ls

HOST_NAME=`hostname`

CREATE_FILE=`hostname`"_before_ini_".txt

echo > $CREATE_FILE 2>&1

echo "INFO_CHKSTART"  >> $CREATE_FILE 2>&1
echo >> $CREATE_FILE 2>&1

echo "##############################################################################"
echo "##############################################################################"	>> $CREATE_FILE 2>&1
echo " 		Copyright (c) 2016 nanumsec Co. Ltd. All rights Reserved. "
echo " 		Copyright (c) 2016 nanumsec Co. Ltd. All rights Reserved. "					>> $CREATE_FILE 2>&1
echo "		Linux Vulnerability Scanner Version $BUILD_VER ($LAST_UPDATE)"
echo "		Linux Vulnerability Scanner Version $BUILD_VER ($LAST_UPDATE)"				>> $CREATE_FILE 2>&1
echo "##############################################################################"
echo "##############################################################################"	>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1
echo "######### Starting Linux Vulnerability Scanner $BUILD_VER #########"
echo "######### Starting Linux Vulnerability Scanner $BUILD_VER #########"				>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1
echo " "
echo " "																				>> $CREATE_FILE 2>&1

echo "#########################################################"
echo "#########################################################"						>> $CREATE_FILE 2>&1
echo "o 호스트 명 : $HOST_NAME"
echo "o 호스트 명 : $HOST_NAME"															>> $CREATE_FILE 2>&1
echo "o 진단일시 : `date`"
echo "o 진단일시 : `date`"																>> $CREATE_FILE 2>&1
echo "#########################################################"						
echo "#########################################################"						>> $CREATE_FILE 2>&1

echo " "																				
echo " "																				>> $CREATE_FILE 2>&1
echo " "																				
echo " "																				>> $CREATE_FILE 2>&1
echo " "																				
echo " "																				>> $CREATE_FILE 2>&1


echo "#################################  커널 정보   #################################" >> $CREATE_FILE 2>&1
uname -a >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "#################################  IP 정보    ##################################" >> $CREATE_FILE 2>&1
ifconfig -a >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "#################################  네트워크 현황 ###############################" >> $CREATE_FILE 2>&1
netstat -an | egrep -i "LISTEN|ESTABLISHED" >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 라우팅 정보 #################################" >> $CREATE_FILE 2>&1
netstat -rn >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 프로세스 현황 ###############################" >> $CREATE_FILE 2>&1
ps -ef >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 사용자 환경 #################################" >> $CREATE_FILE 2>&1
env >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1



U_01() {
  echo -n "U_01. root 계정 원격 접속 제한 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_01. root 계정 원격 접속 제한" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 진단 기준 : 원격 서비스를 사용하지 않거나, 사용 시 root 직접 접속을 차단한 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① Telnet 프로세스 데몬 동작 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1

  if [ `ps -ef | grep -v grep | grep -i "telnet" | wc -l` -gt 0 ]
	  then
          ps -ef | grep -v grep | grep -i "telnet" >> $CREATE_FILE 2>&1
		  echo " " >> $CREATE_FILE 2>&1
    	  echo "☞ Telnet Service enable" >> $CREATE_FILE 2>&1
		  
		  echo " " >> $CREATE_FILE 2>&1
		  echo " " >> $CREATE_FILE 2>&1
  
		  echo "② /etc/securetty 현황" >> $CREATE_FILE 2>&1
	      echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
		  if [ -f /etc/securetty ]
			then
			  cat /etc/securetty | grep -i "pts" >> $CREATE_FILE 2>&1
			  if [ `cat /etc/securetty | grep -i "pts" | grep -v '#' | wc -l` -eq 0 ]
			    then
				  result_telnet='true'
				else
				  result_telnet='false'
			  fi
			else
			   echo "/etc/securetty파일이 존재하지 않습니다." >> $CREATE_FILE 2>&1
			   result_telnet='false'
		   fi
		   
		   echo " " >> $CREATE_FILE 2>&1
		   
		   echo "ⓢ /etc/pam.d/login 현황" >> $CREATE_FILE 2>&1
	       echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
		   if [ -f /etc/pam.d/login ]
			then
			  cat /etc/pam.d/login | grep -i "pam_securetty.so" >> $CREATE_FILE 2>&1
			  if [ `cat /etc/pam.d/login | grep "pam_securetty.so" | grep -v "#" | wc -l` -eq 0 ]
			    then
				  result_telnet='false'
				else
				  result_telnet='true'
			  fi
			else
			   echo "/etc/pam.d/login파일이 존재하지 않습니다." >> $CREATE_FILE 2>&1
			   result_telnet='false'
		   fi
   else
      	echo "☞ Telnet Service disable" >> $CREATE_FILE 2>&1
		result_telnet='true'		
  fi
  
  
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  
  
  echo "① SSH 프로세스 데몬 동작 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1

  if [ `ps -ef | grep sshd | grep -v "grep" | wc -l` -eq 0 ]
	  then
		  echo "☞ SSH Service Disable" >> $CREATE_FILE 2>&1
		  result_sshd='true'
	  else
		  ps -ef | grep sshd | grep -v "grep" >> $CREATE_FILE 2>&1
		  echo " " >> $CREATE_FILE 2>&1 
		  echo "☞ SSH Service Enable" >> $CREATE_FILE 2>&1
		  
		  echo " " >> $CREATE_FILE 2>&1 
		  echo " " >> $CREATE_FILE 2>&1 
		  
		  echo "② sshd_config파일 확인" >> $CREATE_FILE 2>&1
		  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1

		  echo " " > ssh-result.nanum

		  ServiceDIR="/etc/sshd_config /etc/ssh/sshd_config /usr/local/etc/sshd_config /usr/local/sshd/etc/sshd_config /usr/local/ssh/etc/sshd_config /etc/opt/ssh/sshd_config"

		  for file in $ServiceDIR
			do
				if [ -f $file ]
					then
						if [ `cat $file | grep "PermitRootLogin" | grep -v "setting" | wc -l` -gt 0 ]
							then
							cat $file | grep "PermitRootLogin" | grep -v "setting" | awk '{print "SSH 설정파일('${file}'): "}' >> ssh-result.nanum
							echo " " >> $CREATE_FILE 2>&1
							cat $file | grep "PermitRootLogin" | grep -v "setting" | awk '{print $0 }' >> ssh-result.nanum 
							if [ `cat $file | grep -i "PermitRootLogin no" | grep -v '#' | wc -l` -gt 0 ]
								then
									result_sshd='true'
								else
									result_sshd='false'
							fi
						else	
							echo "SSH 설정파일($file): PermitRootLogin 설정이 존재하지 않습니다." >> ssh-result.nanum
						fi
						if [ `cat $file | grep -i "banner" | grep -v "default banner" | wc -l` -gt 0 ]
							then
								cat $file | grep -i "banner" | grep -v "default banner" | awk '{print "SSH 설정파일('${file}'): " $0 }' >> ssh-banner.nanum
						else
							echo "ssh 로그인 전 출력되는 배너지정이 되어 있지 않습니다. " >> ssh-banner.nanum
						fi	
						# U_67 항목 ssh 배너설정 여부 추가, ssh-banner.nanum 파일 해당 항목에서 제거
				fi
			done 
			
			  if [ `cat ssh-result.nanum | grep -v "^ *$" | wc -l` -gt 0 ]
				then
					cat ssh-result.nanum | grep -v "^ *$" >> $CREATE_FILE 2>&1
			  else
				echo "SSH 설정파일을 찾을 수 없습니다. (인터뷰/수동점검)" >> $CREATE_FILE 2>&1
			  fi
			
	fi

  echo " " >> $CREATE_FILE 2>&1 
  echo " " >> $CREATE_FILE 2>&1 
  
  if [ $result_telnet = 'true' -a $result_sshd = 'true' ]
    then
      echo "★ U_01. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_01. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi
  

  rm -rf ssh-result.nanum

  
  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_02() {
  echo -n "U_02. 패스워드 복잡성 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_02. 패스워드 복잡성 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 영문·숫자·특수문자가 혼합된 8자리 이상의 패스워드가 설정된 경우 양호(공공기관 9자리)" >> $CREATE_FILE 2>&1
  echo "min_class=4 : 최소 4가지 이상의 조합 포함" >> $CREATE_FILE 2>&1
  echo "minlen=8 : 최소 8가지 자리 이상의 패스워드 사용" >> $CREATE_FILE 2>&1
  echo "enforce_for_root : root 계정의 경우에도 정책 적용" >> $CREATE_FILE 2>&1
  echo "lcredit=-1 : 최소 1개 이상의 소문자 포함" >> $CREATE_FILE 2>&1
  echo "ucredit=-1 : 최소 1개 이상의 대문자 포함" >> $CREATE_FILE 2>&1
  echo "dcredit=-1 : 최소 1개 이상의 숫자 포함" >> $CREATE_FILE 2>&1
  echo "ocredit=-1 : 최소 1개 이상의 특수문자 포함" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  # U_02_credit_1=0
  # U_02_credit_2=0
  if [ -f /etc/security/pwquality.conf ]
	then
		echo "[pwquality.conf 설정 현황]" >> $CREATE_FILE 2>&1
		cat /etc/security/pwquality.conf | grep -v "#" >> $CREATE_FILE 2>&1
	fi
		
  if [ -f /etc/pam.d/common-passwd ]
	then
		echo "[common-passwd 설정 현황]" >> $CREATE_FILE 2>&1
		cat /etc/pam.d/common-passwd | grep -v "#" >> $CREATE_FILE 2>&1
	fi
	
  if [ -f /etc/pam.d/system-auth ]
	then
		echo "[system-auth 설정 현황]" >> $CREATE_FILE 2>&1
		cat /etc/pam.d/system-auth | grep -v "#" >> $CREATE_FILE 2>&1
	fi
	

	echo "★ U_02. 결과 : 수동점검" >> $CREATE_FILE 2>&1
	


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
  
}


U_03() {
  echo -n "U_03. 계정 잠금 임계값 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_03. 계정 잠금 임계값 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 계정 잠금 임계값이 5이하의 값으로 설정되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  
  if [ -f /etc/pam.d/system-auth ]; then
    echo "[/etc/pam.d/system-auth 설정 현황]" >> $CREATE_FILE 2>&1
	cat /etc/pam.d/system-auth | grep -v "#" >> $CREATE_FILE 2>&1
  fi

  if [ -f /etc/pam.d/common-auth ]; then
    echo "[/etc/pam.d/common-auth 설정 현황]" >> $CREATE_FILE 2>&1
	cat /etc/pam.d/common-auth | grep -v "#" >> $CREATE_FILE 2>&1
  fi
	
  if [ -f /etc/pam.d/password-auth ]; then
    echo "[/etc/pam.d/password-auth 설정 현황]" >> $CREATE_FILE 2>&1
	cat /etc/pam.d/password-auth | grep -v "#" >> $CREATE_FILE 2>&1
  fi
	
  echo " " >> $CREATE_FILE 2>&1

  
	echo "★ U_03. 결과 : 수동점검" >> $CREATE_FILE 2>&1
		
		
  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_04() {
  echo -n "U_04. 패스워드 최대 사용기간 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_04. 패스워드 최대 사용기간 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 패스워드 최대 사용기간이 90일(12주) 이하로 설정되어 있을 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/login.defs ]
    then
      echo "[패스워드 설정 현황]" >> $CREATE_FILE 2>&1
      cat /etc/login.defs | grep -i "PASS_MAX_DAYS" | grep -v "#" >> $CREATE_FILE 2>&1
    else
      echo " /etc/login.defs 파일이 존재하지 않음 " >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  echo " " > password.nanum
  
  if [ `cat /etc/login.defs | grep -i "PASS_MAX_DAYS" | grep -v "#" | awk '{print $2}'` -le 90 ]
    then
      echo "양호" >> password.nanum 2>&1
    else
      echo "취약" >> password.nanum 2>&1
  fi


  if [ `cat password.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_04. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_04. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  rm -rf password.nanum


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_05() {
  echo -n "U_05. 패스워드 파일 보호 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_05 패스워드 파일 보호" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 쉐도우 패스워드를 사용하거나, 패스워드를 암호화하여 저장하는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/shadow ]
    then
	  echo "[/etc/shadow 파일 설정 현황]" >> $CREATE_FILE 2>&1
      cat /etc/shadow  >> $CREATE_FILE 2>&1
    else
      echo "/etc/shadow 파일이 존재하지 않습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1


  if [ -f /etc/shadow ]
    then
      echo "★ U_05. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_05. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

# 파일 및 디렉토리 관리

U_06() {
  echo -n "U_06. root 홈, 패스 디렉터리 권한 및 패스 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_06. root 홈, 패스 디렉터리 권한 및 패스 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : PATH 환경변수에 '.' 이 맨 앞이나 중간에 포함되지 않은 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo " " >> $CREATE_FILE 2>&1
  echo "① PATH 환경변수 현황" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1	  
  echo $PATH >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo " " >> $CREATE_FILE 2>&1

  if [ `echo $PATH | grep "\.:" | wc -l` -eq 0 ]
    then
      echo "★ U_06. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_06. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_07() {
  echo -n "U_07. 파일 및 디렉터리 소유자 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_07. 파일 및 디렉터리 소유자 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 소유자가 존재하지 않은 파일 및 디렉터리가 존재하지 않은 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① 소유자가 존재하지 않는 파일" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  for i in /home /usr /tmp
  do
    find $i -nouser >> file-own.nanum
  done
  
  if [ -s file-own.nanum ]
    then
	    cat file-own.nanum >> $CREATE_FILE 2>&1
    else
	    echo "소유자가 존재하지 않는 파일이 발견되지 않았습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  
  if [ -s file-own.nanum ]
    then
      echo "★ U_07. 결과 : 취약" >> $CREATE_FILE 2>&1
    else
      echo "★ U_07. 결과 : 양호" >> $CREATE_FILE 2>&1
  fi

  rm -rf file-own.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_08() {
  echo -n "U_08. /etc/passwd 파일 소유자 및 권한 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_08. /etc/passwd 파일 소유자 및 권한 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : /etc/passwd 파일의 소유자가 root이고, 권한이 644 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/passwd ]
    then
	  echo "① /etc/passwd 파일 퍼미션 확인" >> $CREATE_FILE 2>&1
      echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
      ls -alL /etc/passwd >> $CREATE_FILE 2>&1
    else
      echo " /etc/passwd 파일이 없습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1


  if [ `ls -alL /etc/passwd | grep "...-.--.--" | wc -l` -eq 1 ]
    then
      echo "★ U_08. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_08. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_09() {
  echo -n "U_09. /etc/shadow 파일 소유자 및 권한 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_09. /etc/shadow 파일 소유자 및 권한 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : /etc/shadow 파일의 소유자가 root이고, 권한이 400 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1


  if [ -f /etc/shadow ]
    then
      echo "① /etc/shadow 파일 퍼미션 확인" >> $CREATE_FILE 2>&1
      echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
	  ls -alL /etc/shadow >> $CREATE_FILE 2>&1
    else
      echo " /etc/shadow 파일이 없습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1


  if [ `ls -alL /etc/shadow | grep "..--------" | wc -l` -eq 1 ]
    then
      echo "★ U_09. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_09. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_10() {
  echo -n "U_10. /etc/hosts 파일 소유자 및 권한 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_10. /etc/hosts 파일 소유자 및 권한 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : /etc/hosts 파일의 소유자가 root이고, 권한이 644 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/hosts ]
    then
		echo "① /etc/hosts 파일 퍼미션 확인" >> $CREATE_FILE 2>&1
    	echo "----------------------------------------------------------------" >> $CREATE_FILE 2>&1	
      ls -alL /etc/hosts >> $CREATE_FILE 2>&1
		echo "② /etc/hosts 파일 내용" >> $CREATE_FILE 2>&1
		  cat /etc/hosts >> $CREATE_FILE 2>&1
    else
      echo " /etc/hosts 파일이 없습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/hosts ]
   then
  if [ `ls -alL /etc/hosts | grep "...-.--.--" | wc -l` -eq 1 ]
    then
      echo "★ U_10. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_10. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi
  fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_11() {
  echo -n "U_11. /etc/(x)inetd.conf 파일 소유자 및 권한 설정 >>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_11. /etc/(x)inetd.conf 파일 소유자 및 권한 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : /etc/(X)inetd.conf파일의 소유자가 root이고, 권한이 644 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1


  if [ -d /etc/xinetd.d ] 
    then
	  echo "☞ /etc/xinetd.d 디렉토리 내용 현황." >> $CREATE_FILE 2>&1
      ls -al /etc/xinetd.d/* >> $CREATE_FILE 2>&1
    else
      echo "/etc/xinetd.d 디렉토리가 없습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/xinetd.conf ]
	then
	   echo "☞ /etc/xinetd.conf 파일 퍼미션 현황." >> $CREATE_FILE 2>&1
	   ls -al /etc/xinetd.conf
	else
		echo "/etc/xinetd.conf 파일이 없습니다." >> $CREATE_FILE 2>&1
	fi
	echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/inetd.conf ]
    then
	  echo "☞ /etc/inetd.conf 파일 퍼미션 현황." >> $CREATE_FILE 2>&1
      ls -al /etc/inetd.conf >> $CREATE_FILE 2>&1
    else
      echo "/etc/inetd.conf 파일이 없습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  echo " " > inetd.nanum

  if [ -f /etc/inetd.conf ]
    then
      if [ `ls -alL /etc/inetd.conf | awk '{print $1}' | grep '...-.--.--'| wc -l` -eq 1 ]
        then
          echo "양호" >> inetd.nanum
        else
          echo "취약" >> inetd.nanum
      fi
    else
      echo "" >> inetd.nanum
  fi

 if [ -f /etc/xinetd.conf ]
    then
      if [ `ls -alL /etc/xinetd.conf | awk '{print $1}' | grep '...-.--.--'| wc -l` -eq 0 ]
        then
          echo "취약" >> inetd.nanum
        else
          echo "양호" >> inetd.nanum
      fi
    else
      echo "" >> inetd.nanum
  fi
  echo " " >> $CREATE_FILE 2>&1

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d/* | awk '{print $1}' | grep '.....--.--'| wc -l` -eq 0 ]
        then
          echo "취약" >> inetd.nanum
        else
          echo "양호" >> inetd.nanum
      fi
    else
      echo "" >> inetd.nanum
  fi

  if [ `cat inetd.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_11. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_11. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  rm -rf inetd.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_12() {
  echo -n "U_12. /etc/syslog.conf 파일 소유자 및 권한 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_12. /etc/syslog.conf 파일 소유자 및 권한 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : /etc/syslog.conf 파일의 소유자가 root이고, 권한이 644 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1


	if [ -f  /etc/syslog.conf ] #
	then
		echo '☞ syslog.conf 파일 권한 ' >>  $CREATE_FILE 2>&1
		ls -alL /etc/syslog.conf  >> $CREATE_FILE 2>&1
	else
		echo "/etc/syslog.conf 파일이 없습니다"  >> $CREATE_FILE 2>&1
	fi
	echo " " >> $CREATE_FILE 2>&1
	if [ -f /etc/rsyslog.conf ]
	then
		echo '☞ rsyslog.conf 파일 권한 '  >> $CREATE_FILE 2>&1
		ls -alL /etc/rsyslog.conf >> $CREATE_FILE 2>&1
	else
		echo "/etc/rsyslog.conf 파일이 없습니다"  >> $CREATE_FILE 2>&1
	fi
	echo " " >> $CREATE_FILE 2>&1
	if [ -f /etc/syslog-ng.conf ]
	then
		echo '☞ syslog-ng.conf 파일 권한 '  >> $CREATE_FILE 2>&1
		ls -alL /etc/syslog-ng.conf  >> $CREATE_FILE 2>&1
   else
		echo "/etc/syslog-ng.conf 파일이 없습니다"  >> $CREATE_FILE 2>&1
	fi

	echo " " >> $CREATE_FILE 2>&1

	if [ -f /etc/syslog.conf ]
	then
		if [ `ls -alL /etc/syslog.conf | awk '{print $1}' | grep '...-.--.--' | wc -l` -eq 1 ]
			then
				echo "★ U_12. 결과 : 양호" >> $CREATE_FILE 2>&1
		else
			echo "★ U_12. 결과 : 취약" >> $CREATE_FILE 2>&1
		fi
	else if [ -f /etc/rsyslog.conf ]
	then 
		if [ `ls -alL /etc/rsyslog.conf | awk '{print $1}' | grep '...-.--.--' | wc -l` -eq 1 ]
			then
				echo "★ U_12. 결과 : 양호" >> $CREATE_FILE 2>&1
		else
			echo "★ U_12. 결과 : 취약" >> $CREATE_FILE 2>&1
		fi

	else if [ -f /etc/syslog-ng.conf ]
	then 
		if [ `ls -alL /etc/syslog-ng.conf | awk '{print $1}' | grep '...-.--.--' | wc -l` -eq 1 ]
			then
				echo "★ U_12. 결과 : 양호" >> $CREATE_FILE 2>&1
		else
			echo "★ U_12. 결과 : 취약" >> $CREATE_FILE 2>&1
		fi

	else
	echo "★ U_12. 결과 : 수동점검" >> $CREATE_FILE 2>&1
	fi
	fi
	fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_13() {
  echo -n "U_13. /etc/service 파일 소유자 및 권한 설정  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_13. /etc/service 파일 소유자 및 권한 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : /etc/service 파일의 소유자가 root이고, 권한이 644 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  if [ -f  /etc/services ]
    then
	 echo "① /etc/services 파일 퍼미션 확인" >> $CREATE_FILE 2>&1
     echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1	
      ls -alL /etc/services  >> $CREATE_FILE 2>&1
    else
      echo " /etc/services 파일이 없습니다"  >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/services ]
    then
      if [ `ls -alL /etc/services | awk '{print $1}' | grep '.....--.--' | wc -l` -eq 1 ]
        then
          echo "★ U_13. 결과 : 양호" >> $CREATE_FILE 2>&1
       else
          echo "★ U_13. 결과 : 취약" >> $CREATE_FILE 2>&1
      fi
    else
      echo "★ U_13. 결과 : 수동점검" >> $CREATE_FILE 2>&1
  fi

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_14() {
  echo -n "U_14. SUID, SGID, Sticky bit 설정파일 점검 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_14. SUID, SGID, Sticky bit 설정파일 점검 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : SUID, SGID, Sticky bit 권한이 부여된 파일을 점검하여 불필요하게 부여된 파일이 없을경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  FILES="/sbin/dump /usr/bin/lpq-lpd /usr/bin/newgrp /sbin/restore /usr/bin/lpr /usr/sbin/lpc /sbin/unix_chkpwd /usr/bin/lpr-lpd /usr/sbin/lpc-lpd /usr/bin/at /usr/bin/lprm /usr/sbin/traceroute /usr/bin/lpq /usr/bin/lprm-lpd"

  for check_file in $FILES
    do
      if [ -f $check_file ]
        then
          if [ -g $check_file -o -u $check_file ]
            then
              echo `ls -alL $check_file` >> $CREATE_FILE 2>&1
            else
              echo $check_file "파일에 SUID, SGID가 부여되어 있지 않습니다" >> $CREATE_FILE 2>&1
          fi
        else
          echo $check_file "이 없습니다" >> $CREATE_FILE 2>&1
      fi
    done

  echo " " >> $CREATE_FILE 2>&1


  echo "setuid " > set.nanum

  FILES="/sbin/dump /usr/bin/lpq-lpd /usr/bin/newgrp /sbin/restore /usr/bin/lpr /usr/sbin/lpc /sbin/unix_chkpwd /usr/bin/lpr-lpd /usr/sbin/lpc-lpd /usr/bin/at /usr/bin/lprm /usr/sbin/traceroute /usr/bin/lpq /usr/bin/lprm-lpd"

  for check_file in $FILES
    do
      if [ -f $check_file ]
        then
          if [ `ls -alL $check_file | awk '{print $1}' | grep -i 's'| wc -l` -gt 0 ]
            then
              ls -alL $check_file |awk '{print $1}' | grep -i 's' >> set.nanum
            else
              echo " " >> set.nanum
          fi
      fi
    done

  if [ `cat set.nanum | awk '{print $1}' | grep -i 's' | wc -l` -gt 1 ]
    then
      echo "★ U_14. 결과 : 취약" >> $CREATE_FILE 2>&1
    else
      echo "★ U_14. 결과 : 양호" >> $CREATE_FILE 2>&1
  fi

  rm -rf set.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_15() {
  echo -n "U_15. 사용자, 시스템 시작파일 및 환경파일 소유자 및 권한 설정 >>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_15. 사용자, 시스템 시작파일 및 환경파일 소유자 및 권한 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 홈 디렉터리 환경변수 파일 소유자가 root 또는 해당 계정으로 지정되어 있고," >> $CREATE_FILE 2>&1
  echo "              권한이 644 이하로 부여되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1


  echo " " >> $CREATE_FILE 2>&1
  HOMEDIRS=`cat /etc/passwd | awk -F":" 'length($6) > 0 {print $6}' | sort -u | grep -v '/bin/false' | grep -v 'nologin' | grep -v "#"`
  FILES=".profile .cshrc .kshrc .login .bash_profile .bashrc .bash_login .exrc .netrc .history .sh_history .bash_history .dtprofile"

  for file in $FILES
  do
    FILE=/$file
    if [ -f $FILE ]
      then
        ls -al $FILE >> $CREATE_FILE 2>&1
    fi
  done

  for dir in $HOMEDIRS
  do
    for file in $FILES
    do
      FILE=$dir/$file
        if [ -f $FILE ]
          then
          ls -al $FILE >> $CREATE_FILE 2>&1
        fi
    done
  done
  echo " " >> $CREATE_FILE 2>&1

  echo " " > home.nanum

  HOMEDIRS=`cat /etc/passwd | awk -F":" 'length($6) > 0 {print $6}' | sort -u | grep -v '/bin/false' | grep -v 'nologin' | grep -v "#"`
  FILES=".profile .cshrc .kshrc .login .bash_profile .bashrc .bash_login .exrc .netrc .history .sh_history .bash_history .dtprofile"

  for file in $FILES
    do
      if [ -f /$file ]
        then
          if [ `ls -alL /$file |  awk '{print $1}' | grep "........-." | wc -l` -eq 0 ]
            then
              echo "취약" >> home.nanum
            else
              echo "양호" >> home.nanum
          fi
        else
          echo "양호" >> home.nanum
      fi
    done

  for dir in $HOMEDIRS
    do
      for file in $FILES
        do
          if [ -f $dir/$file ]
            then
              if [ `ls -al $dir/$file | awk '{print $1}' | grep "........-." | wc -l` -eq 0 ]
                then
                  echo "취약" >> home.nanum
                else
                  echo "양호" >> home.nanum
              fi
            else
              echo "양호" >> home.nanum
          fi
        done
    done

  if [ `cat home.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_15. 결과 : 수동점검" >> $CREATE_FILE 2>&1
    else
      echo "★ U_15. 결과 : 수동점검" >> $CREATE_FILE 2>&1
  fi

  rm -rf home.nanum


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_16() {
  echo -n "U_16. world writable 파일 점검 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_16. world writable 파일 점검 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : world writable 파일 존재 여부를 확인하고, 존재 시 설정이유를 확인하고 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

for i in /home /tmp /etc /var 
	do
		find $i -name '*' -type d >> dir.txt   2>&1
done 

for D in `cat dir.txt`
	do
		find $D -perm -2 -ls | awk '{ print $3":"$5":"$6":"$11}' | grep -v ^l >>world.nanum  2>&1
			world=`ls -al world.nanum | awk '{print $5}'`
				if [ $world -gt 1000 ]
				then
					break 1 
				fi
done 

  if [ -s world.nanum ]
    then
	    cat world.nanum >> $CREATE_FILE 2>&1
    else
	  echo "☞ World Writable 권한이 부여된 파일이 발견되지 않았습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -s world.nanum ]
    then
      echo "★ U_16. 결과 : 취약" >> $CREATE_FILE 2>&1
    else
      echo "★ U_16. 결과 : 양호" >> $CREATE_FILE 2>&1
  fi

 rm -rf dir.txt  
  rm -rf world.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}



U_17() {
  echo -n "U_17. $HOME/.rhosts, hosts.equiv 사용 금지 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_17. $HOME/.rhosts, hosts.equiv 사용금지 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : exec(512/tcp), login(513/tcp), shell(514/tcp)서비스를 사용하지 않거나, 사용 시 아래와 같은 설정이 적용된 경우 양호" >> $CREATE_FILE 2>&1
  echo "              1. /etc/hosts.equiv 및 $HOME/.rhosts 파일 소유자가 root 또는, 해당 계정인 경우" >> $CREATE_FILE 2>&1
  echo "              2. /etc/hosts.equiv 및 $HOME/.rhosts 파일 권한이 600 이하인 경우" >> $CREATE_FILE 2>&1
  echo "              3. /etc/hosts.equiv 및 $HOME/.rhosts 파일 설정에 '+' 설정이 없는 경우" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  SERVICE_INETD="shell|login|exec"

  echo "■ 서비스 포트 활성화 여부 확인" >> $CREATE_FILE 2>&1
  echo "------------------------- " >> $CREATE_FILE 2>&1
if [ `netstat -na | egrep ":512|:513|:514" | grep -i "listen" | grep -i "tcp" | wc -l` -ge 1 ]
  then
    netstat -na | egrep ":512|:513|:514" | grep -i "litsen" | grep -i "tcp" >> $CREATE_FILE 2>&1
    echo " " >> $CREATE_FILE 2>&1
    echo "r command Sevice Enable" >> $CREATE_FILE 2>&1
    echo "취약" >> trust.nanum
    echo " " >> $CREATE_FILE 2>&1
  
  
  echo "■ /etc/xinetd.d 서비스 " >> $CREATE_FILE 2>&1
  echo "------------------------- " >> $CREATE_FILE 2>&1
if [ -d /etc/xinetd.d/ ]; then
  if [ `ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD |egrep -v "grep|klogin|kshell|kexec" | wc -l` -gt 0 ]
    then
      ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD  >> $CREATE_FILE 2>&1
    else
      echo "r 서비스가 존재하지 않음" >> $CREATE_FILE 2>&1
  fi
fi
  echo " " >> $CREATE_FILE 2>&1
  echo "■ /etc/xinetd.d 내용 " >> $CREATE_FILE 2>&1
  echo "---------------------- " >> $CREATE_FILE 2>&1
if [ -d /etc/xinetd.d/ ]; then 
  if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | wc -l` -gt 0 ]
    then
      for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | awk '{print $9}'`
      do
        echo " $VVV 파일" >> $CREATE_FILE 2>&1
        cat /etc/xinetd.d/$VVV | grep -i "disable" >> $CREATE_FILE 2>&1
        echo "   " >> $CREATE_FILE 2>&1
      done
    else
      echo "xinetd.d디렉터리에 r 계열 파일이 없습니다" >> $CREATE_FILE 2>&1
  fi
fi
  echo " " >> $CREATE_FILE 2>&1

  SERVICE_INETD="rsh|rlogin|rexec|shell|login|exec"

  echo "■ inetd.conf 파일에서 'r' commnad 관련 서비스 상태" >> $CREATE_FILE 2>&1
  echo "----------------------------------------------------- " >> $CREATE_FILE 2>&1
  if [ -f /etc/inetd.conf ]
    then
      cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" >> $CREATE_FILE 2>&1
    else
      echo "/etc/inetd.conf 파일이 존재하지 않습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | wc -l` -gt 0 ]
        then
          for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | awk '{print $9}'`
          do
            if [ `cat /etc/xinetd.d/$VVV | grep -i "disable" | grep -i "no" | wc -l` -gt 0 ]
              then
                echo "r command" > r_temp
              else
                echo "양호" >> trust.nanum
            fi
          done
        else
          echo "양호" >> trust.nanum
      fi
    elif [ -f /etc/inetd.conf ]
      then
        if [ `cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" |wc -l` -eq 0 ]
          then
            echo "양호" >> trust.nanum
          else
            echo "r command" > r_temp
        fi
      else
        echo "양호" >> trust.nanum
  fi


  HOMEDIRS=`cat /etc/passwd | awk -F":" 'length($6) > 0 {print $6}' | sort -u`
  FILES="/.rhosts"



  if [ -s r_temp ]
    then
	  echo "■ /etc/hosts.equiv 파일 현황 " >> $CREATE_FILE 2>&1
	  echo "-------------------------------- " >> $CREATE_FILE 2>&1
      if [ -f /etc/hosts.equiv ]
        then
          ls -alL /etc/hosts.equiv >> $CREATE_FILE 2>&1
          echo " " >> $CREATE_FILE 2>&1
          echo "/etc/hosts.equiv 파일 설정 내용" >> $CREATE_FILE 2>&1
          cat /etc/hosts.equiv >> $CREATE_FILE 2>&1
        else
          echo "/etc/hosts.equiv 파일이 존재하지 않습니다." >> $CREATE_FILE 2>&1
      fi
    else
      echo " " >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -s r_temp ]
    then
	  echo "■ $HOME/.rhosts 파일 현황 " >> $CREATE_FILE 2>&1
	  echo "-------------------------------- " >> $CREATE_FILE 2>&1
      for dir in $HOMEDIRS
        do
          for file in $FILES
            do
              if [ -f $dir$file ]
                then
                  ls -alL $dir$file  >> $CREATE_FILE 2>&1
                  echo " " >> $CREATE_FILE 2>&1
                  echo "- $dir$file 설정 내용" >> $CREATE_FILE 2>&1
                  cat $dir$file | grep -v "#" >> $CREATE_FILE 2>&1
                else
                  echo "없음" >> nothing.nanum
              fi
            done
        done
    else
      echo " " >> $CREATE_FILE 2>&1
  fi

  if [ -f nothing.nanum ]
    then
      echo "/.rhosts 파일이 존재하지 않습니다. " >> $CREATE_FILE 2>&1
  fi

  if [ -s r_temp ]
    then
      if [ -f /etc/hosts.equiv ]
        then
          if [ `ls -alL /etc/hosts.equiv |  awk '{print $1}' | grep "....------" | wc -l` -eq 1 ]
            then
              echo "양호" >> trust.nanum
            else
              echo "취약" >> trust.nanum
          fi
          if [ `cat /etc/hosts.equiv | grep "+" | grep -v "grep" | grep -v "#" | wc -l` -eq 0 ]
            then
              echo "양호" >> trust.nanum
            else
              echo "취약" >> trust.nanum
          fi
        else
          echo "양호" >> trust.nanum
      fi
    else
      echo "양호" >> trust.nanum
  fi


  if [ -s r_temp ]
    then
      for dir in $HOMEDIRS
	      do
	        for file in $FILES
	          do
	            if [ -f $dir$file ]
	              then
                  if [ `ls -alL $dir$file |  awk '{print $1}' | grep "....------" | wc -l` -eq 1 ]
                    then
                      echo "양호" >> trust.nanum
                    else
                      echo "취약" >> trust.nanum
                  fi
                  if [ `cat $dir$file | grep "+" | grep -v "grep" | grep -v "#" |wc -l ` -eq 0 ]
                    then
                      echo "양호" >> trust.nanum
                    else
                      echo "취약" >> trust.nanum
                  fi
                fi
            done
        done
    else
      echo "양호" >> trust.nanum
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ `cat trust.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_17. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_17. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi
else
    echo " " >> $CREATE_FILE 2>&1
    echo "r command Sevice Disable" >> $CREATE_FILE 2>&1
    echo " " >> $CREATE_FILE 2>&1
    echo "★ U_17. 결과 : 양호" >> $CREATE_FILE 2>&1
    echo " " >> $CREATE_FILE 2>&1
  fi

  rm -rf trust.nanum r_temp nothing.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_18() {
  echo -n "U_18. 접속 IP 및 포트 제한 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_18. 접속 IP 및 포트 제한 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : /etc/hosts.deny 파일에 ALL Deny 설정 후" >> $CREATE_FILE 2>&1
  echo "              /etc/hosts.allow 파일에 접근을 허용할 특정 호스트를 등록한 경우" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/hosts.deny ]
    then
      echo "☞ /etc/hosts.deny 파일 내용" >> $CREATE_FILE 2>&1
      cat /etc/hosts.deny >> $CREATE_FILE 2>&1
    else
      echo "/etc/hosts.deny 파일 없음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/hosts.allow ]
    then
      echo "☞ /etc/hosts.allow 파일 내용" >> $CREATE_FILE 2>&1
      cat /etc/hosts.allow >> $CREATE_FILE 2>&1
    else
      echo "/etc/hosts.allow 파일 없음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/hosts.deny ]
    then
      if [ `cat /etc/hosts.deny  | grep -v "#" | sed 's/ *//g' |  grep "ALL:ALL" |wc -l ` -gt 0 ]
        then
          echo "양호" >> IP_ACL.nanum
        else
          echo "취약" >> IP_ACL.nanum
      fi
    else
      echo "취약" >> IP_ACL.nanum
  fi

  if [ -f /etc/hosts.allow ]
    then
      if [ `cat /etc/hosts.allow | grep -v "#" | sed 's/ *//g' | grep -v "^$" | grep -v "ALL:ALL" | wc -l ` -gt 0 ]
        then
          echo "양호" >> IP_ACL.nanum
        else
          echo "취약" >> IP_ACL.nanum
      fi
    else
      echo "취약" >> IP_ACL.nanum
  fi


  if [ `cat IP_ACL.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_18. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_18. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi


rm -rf IP_ACL.nanum


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_19() {
  echo -n "U_39. cron 파일 소유자 및 권한 설정  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_39. cron 파일 소유자 및 권한 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : cron 파일 소유자가 root이고, 권한이 640 이하인 경우 양호" >> $CREATE_FILE 2>&1
  echo "              두개의 파일 모두 없을 경우 OS 버전마다 루트만 사용할 수 있는 경우와 모든 사용자가 사용할 수 있는 경우가 있으므로 담당자 확인 필요" >>  $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  crons="/etc/crontab /etc/cron.daily/* /etc/cron.hourly/* /etc/cron.monthly/* /etc/cron.weekly/* /var/spool/cron/*"
  crond="/etc/cron.deny /etc/cron.allow"

  echo "① Cron 프로세스 활성화 상태" >> $CREATE_FILE 2>&1
  echo "----------------------------" >> $CREATE_FILE 2>&1 
  if [ `ps -ef | grep cron | grep -v grep | wc -l` -ge 1 ];then
    ps -ef | grep cron | grep -v grep >> $CREATE_FILE 2>&1
	  echo " " >> $CREATE_FILE 2>&1
	  echo "☞ cron Service Enable"  >> $CREATE_FILE 2>&1
	  echo " " >> $CREATE_FILE 2>&1
	   
  echo "② Cron 파일 권한  " >> $CREATE_FILE 2>&1
  echo "----------------------------" >> $CREATE_FILE 2>&1
   for check_dir in $crons
   do
    if [ -f $check_dir ]
      then
        ls -alL $check_dir >> $CREATE_FILE 2>&1
      else
        echo $check_dir "이 없습니다" >> $CREATE_FILE 2>&1
    fi
  done
  echo " " >>$CREATE_FILE 2>&1
  echo "③ Cron.allow, Cron.deny 파일 내용" >> $CREATE_FILE 2>&1
  echo "----------------------------" >> $CREATE_FILE 2>&1
	for check_dir in $crond
   do
    if [ -f $check_dir ]
      then
        ls -alL $check_dir >> $CREATE_FILE 2>&1
			if [ `cat $check_dir | wc -l` -ge 1 ]
			then
				echo "-----------------------" >> $CREATE_FILE 2>&1
				echo $check_dir'파일의 내용'>>$CREATE_FILE 2>&1
				cat $check_dir >> $CREATE_FILE 2>&1
				echo " " >>$CREATE_FILE 2>&1
			else
				echo "-----------------------" >> $CREATE_FILE 2>&1
				echo $check_dir"파일의 내용없음">> $CREATE_FILE 2>&1
        echo " " >>$CREATE_FILE 2>&1
				echo "취약" >> crontab.nanum
			fi
    else
      echo $check_dir"파일이 없습니다" >> $CREATE_FILE 2>&1
    fi
  done

  echo " " >> $CREATE_FILE 2>&1

  echo " " > crontab.nanum
     
  for check_dir in $crons
  do
	if [ -f $check_dir ] 
	then
    if [  `ls -alL $check_dir | awk '{print $1}' |grep  '.......---' |wc -l` -eq 0 ]
      then
        echo "취약" >> crontab.nanum
      else
        echo "양호" >> crontab.nanum
    fi
	fi
  done

  for check_dir in $crond
  do
	if [ -f $check_dir ] 
	then
    if [  `ls -alL $check_dir | awk '{print $1}' |grep  '.......---' |wc -l` -eq 0 ]
      then
        echo "취약" >> crontab.nanum
      else
			if [ `cat $check_dir | wc -l` -ge 1 ]
			then 
        		echo "양호" >> crontab.nanum
			else
				echo "취약" >> crontab.nanum
			fi
	  fi
	fi
  done
else
 	echo "☞ cron Service Disable"  >> $CREATE_FILE 2>&1
	echo " " >> $CREATE_FILE 2>&1
	echo "양호" >> crontab.nanum
fi	
  echo " " >> $CREATE_FILE 2>&1

  if [ `cat crontab.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_19. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_19. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi



  rm -rf crontab.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

# 서비스 관리

U_20() {
  echo -n "U_20. Finger 서비스 비활성화 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_20. Finger 서비스 비활성화 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : Finger 서비스가 비활성화 되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  SERVICE_INETD="finger"
  
  echo "■ finger 포트 활성화 상태" >> $CREATE_FILE 2>&1
  echo "--------------------------------------" >> $CREATE_FILE 2>&1
  if [ `netstat -na | grep :79 | grep -i listen | wc -l` -ge 1 ]
	then
		echo "finger 서비스 포트 활성화" >>$CREATE_FILE 2>&1
		echo "취약" >> service.nanum
		echo " " >> $CREATE_FILE 2>&1
		echo " finger Service Enable" >> $CREATE_FILE 2>&1
	

  echo "■ inetd.conf 파일에서 finger 상태" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
  if [ -f /etc/inetd.conf ]
  	then
	    cat /etc/inetd.conf | grep -v "^ *#" | egrep $SERVICE_INETD >> $CREATE_FILE 2>&1
	  else
	    echo "/etc/inetd.conf 파일 존재하지 않음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "■ /etc/xinetd.d 서비스" >> $CREATE_FILE 2>&1
  echo "-------------------------" >> $CREATE_FILE 2>&1
  if [ -d /etc/xinetd.d/ ]; then
   if [ `ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD | wc -l` -gt 0 ]
    then
      ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD  >> $CREATE_FILE 2>&1
    else
      echo "finger 서비스가 존재하지 않음" >> $CREATE_FILE 2>&1
   fi
  fi
  
  echo " " >> $CREATE_FILE 2>&1
  echo "■ /etc/xinetd.d 내용 " >> $CREATE_FILE 2>&1
  echo "------------------------" >> $CREATE_FILE 2>&1
  if [ -d /etc/xinetd.d ]; then
  if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
    then
      for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
      do
        echo " $VVV 파일" >> $CREATE_FILE 2>&1
        cat /etc/xinetd.d/$VVV | grep -i "disable" >> $CREATE_FILE 2>&1
        echo "   " >> $CREATE_FILE 2>&1
      done
    else
      echo "xinetd.d디렉터리에 finger 파일이 없습니다" >> $CREATE_FILE 2>&1
  fi
  fi
  echo " " >> $CREATE_FILE 2>&1


  echo " " > service.nanum

  if [ -f /etc/inetd.conf ]
    then
      if [ `cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | wc -l ` -eq 0 ]
        then
          echo "양호" >> service.nanum
        else
          echo "취약" >> service.nanum
      fi
    else
      echo "양호" >> service.nanum
  fi

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
        then
          for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
          do
            if [ `cat /etc/xinetd.d/$VVV | grep -i "disable" | grep -i "no" | wc -l` -gt 0 ]
              then
                echo "취약" >> service.nanum
              else
                echo "양호" >> service.nanum
            fi
          done
        else
          echo "양호" >> service.nanum
      fi
    else
      echo "양호" >> service.nanum
  fi
 
  
  echo  ' ' 	>> $CREATE_FILE 2>&1
  if [ `cat service.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_20. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_20. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi
else
	echo "finger 서비스 포트 비활성화" >>$CREATE_FILE 2>&1
	echo " " >> $CREATE_FILE 2>&1
	echo " finger Service Disable" >> $CREATE_FILE 2>&1
	echo " " >> $CREATE_FILE 2>&1
	echo "★ U_20. 결과 : 양호" >> $CREATE_FILE 2>&1
		 
  fi
 
  rm -rf service.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

U_21() {
  echo -n "U_21. Anonymous FTP 비활성화 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_21. Anonymous FTP 비활성화 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : Anonymous FTP (익명 ftp) 접속을 차단한 경우 양호" >> $CREATE_FILE 2>&1
  echo "				      기본 FTP, ProFTP경우 ftp계정 삭제여부, vsFTP 경우 설정파일에서 anonymous_enable 부분 확인" >>  $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① FTP 프로세스 활성화 상태" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  if [ `ps -ef | grep ftp  | grep -v grep | wc -l` -eq 0 ];then
    echo " " >> $CREATE_FILE 2>&1
    echo "☞ ftp 서비스 비 실행중 " >> $CREATE_FILE 2>&1
  else
    echo " " >> $CREATE_FILE 2>&1
    ps -ef | grep ftp  | grep -v grep >> $CREATE_FILE >> $CREATE_FILE 2>&1
    echo "☞ ftp 서비스 실행중 " >> $CREATE_FILE 2>&1
    
  fi
  
  if [ -f /etc/inetd.conf ]
    then
      if [ `cat /etc/inetd.conf | grep -v '#' | grep ftp  | grep -v "tftp" |  wc -l` -gt 0  ]
        then
          echo "ftp enable" >> ftpps.nanum
      fi
  fi

  ps -ef | grep ftp  | grep -v grep | grep -v "tftp" >> ftpps.nanum
  echo " " >> $CREATE_FILE 2>&1

  anony_vsftp="/etc/vsftpd/vsftpd.conf /etc/vsftpd.conf"
 
  echo "② FTP Anonymous 관련 현황" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1 
  if [ `cat ftpps.nanum | grep ftp | grep -v grep | wc -l` -gt 0 ]
    then
      if [ -f /etc/passwd ]
        then
    echo "■ /etc/passwd 파일 ftp 계정 존재여부" >> $CREATE_FILE 2>&1
          cat /etc/passwd | grep "ftp" >> $CREATE_FILE 2>&1
        else
          echo "/etc/passwd 파일이 없습니다. " >> $CREATE_FILE 2>&1
      fi  
   echo " " >> $CREATE_FILE 2>&1
   
   for file in $anony_vsftp
    do
    if [ -f $file ]
   then
     echo "■ "$file"파일 내 anonymous enable 설정" >> $CREATE_FILE 2>&1
     cat $file | grep -i "anonymous_enable" >> $CREATE_FILE 2>&1
    fi
    done 
    #vsftpd 확인 추가
    
    else
      echo "☞ ftp 서비스 비 실행중 " >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  
  echo " " > anony.nanum

  if [ `cat ftpps.nanum | grep ftp | grep -v grep | wc -l` -gt 0 ]
    then
      if [ `grep -v "^ *#" /etc/passwd | grep "ftp" | wc -l` -gt 0 ]
        then
          echo "취약" >> anony.nanum
      else
          echo "양호" >> anony.nanum
      fi
   
   for file in $anony_vsftp
    do
    if [ -f $file ]
   then
     if [ `cat $file | grep -i "anonymous_enable" | grep -i "yes" | grep -v "#" | wc -l` -eq 0 ]
      then
        echo "양호" >> anony.nanum
      else
        echo "취약" >> anony.nanum
     fi
    fi
    done  
   #vsftp 확인 추가
   
    else
      echo "양호" >> anony.nanum
  fi

  if [ `cat anony.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_21. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_21. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi
  

  rm -rf anony.nanum

    	


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_22() {
  echo -n "U_22. r 계열 서비스 비활성화  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_22. r 계열 서비스 비활성화 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : r 계열 서비스가 비활성화 되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  SERVICE_INETD="shell|login|exec|rsh|rlogin|rexec"
  
  echo "■ 서비스 포트 활성화 여부 확인" >> $CREATE_FILE 2>&1
  echo "------------------------- " >> $CREATE_FILE 2>&1
if [ `netstat -na | egrep ":512|:513|:514" | grep -i "litsen" | grep -i "tcp" | wc -l` -ge 1 ]
  then
    netstat -na | egrep ":512|:513|:514" | grep -i "litsen" | grep -i "tcp" >> $CREATE_FILE 2>&1
    echo " " >> $CREATE_FILE 2>&1
    echo "r command Sevice Enable" >> $CREATE_FILE 2>&1
    echo "취약" >> test.s
    echo " " >> $CREATE_FILE 2>&1

  echo " " >> $CREATE_FILE 2>&1
  echo "■ /etc/xinetd.d 서비스 " >> $CREATE_FILE 2>&1
  echo "------------------------- " >> $CREATE_FILE 2>&1
if [ -d /etc/xinetd.d/ ]; then
  if [ `ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD |egrep -v "grep|klogin|kshell|kexec" | wc -l` -gt 0 ]
    then
      ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD  >> $CREATE_FILE 2>&1
    else
      echo "r 서비스가 존재하지 않음" >> $CREATE_FILE 2>&1
  fi
fi
  echo " " >> $CREATE_FILE 2>&1
  echo "■ /etc/xinetd.d 내용 " >> $CREATE_FILE 2>&1
  echo "---------------------- " >> $CREATE_FILE 2>&1
if [ -d /etc/xinetd.d ]; then
  if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | wc -l` -gt 0 ]
    then
      for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | awk '{print $9}'`
      do
        echo " $VVV 파일" >> $CREATE_FILE 2>&1
        cat /etc/xinetd.d/$VVV | grep -i "disable" >> $CREATE_FILE 2>&1
        echo "   " >> $CREATE_FILE 2>&1
      done
    else
      echo "xinetd.d디렉터리에 r 계열 파일이 없습니다" >> $CREATE_FILE 2>&1
  fi
fi
  echo " " >> $CREATE_FILE 2>&1

  
  echo "■ inetd.conf 파일에서 'r' commnad 관련 서비스 상태" >> $CREATE_FILE 2>&1
  echo "----------------------------------------------------- " >> $CREATE_FILE 2>&1
  if [ -f /etc/inetd.conf ]
    then
      cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" >> $CREATE_FILE 2>&1
    else
      echo "/etc/inetd.conf 파일이 존재하지 않습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | wc -l` -gt 0 ]
        then
          for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" | awk '{print $9}'`
          do
            if [ `cat /etc/xinetd.d/$VVV | grep -i "disable" | grep -i "no" | wc -l` -gt 0 ]
              then
						
                echo "취약"  >> test.s
                
              else
                echo "양호" >> test.s
            fi
          done
        else
          echo "양호" >> test.s
      fi
    elif [ -f /etc/inetd.conf ]
      then
        if [ `cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | egrep -v "grep|klogin|kshell|kexec" |wc -l` -eq 0 ]
          then
            echo "양호" >> test.s
          else
            echo "취약" >> test.s
            
        fi
      else
        echo "양호" >> test.s
  fi
	
if [ -f test.s ];then
  if [ `cat test.s | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_22. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_22. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi
fi


else
    echo " " >> $CREATE_FILE 2>&1
    echo "r command Sevice Disable" >> $CREATE_FILE 2>&1
    echo " " >> $CREATE_FILE 2>&1
    echo "★ U_22. 결과 : 양호" >> $CREATE_FILE 2>&1
    echo " " >> $CREATE_FILE 2>&1
  fi
  
  rm -rf r_temp
  rm -rf test.s

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}



U_23() {
  echo -n "U_23. DoS 공격에 취약한 서비스 비활성화  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_23. DoS 공격에 취약한 서비스 비활성화 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : DoS 공격에 취약한 echo, discard, daytime, chargen 서비스가 비활성화 된 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  SERVICE_INETD="echo|discard|daytime|chargen"


  echo "■ inetd.conf 파일에서 echo, discard, daytime, chargen 상태" >> $CREATE_FILE 2>&1
  echo "----------------------------------------------------------- " >> $CREATE_FILE 2>&1
	if [ -f /etc/inetd.conf ]
  	then
	    cat /etc/inetd.conf | grep -v "^ *#" | egrep $SERVICE_INETD >> $CREATE_FILE 2>&1
	  else
	    echo "/etc/inetd.conf 파일 존재하지 않음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "■ /etc/xinetd.d 서비스" >> $CREATE_FILE 2>&1
  echo "-------------------------" >> $CREATE_FILE 2>&1
if [ -d /etc/xinetd.d/ ]; then
  if [ `ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD | wc -l` -gt 0 ]
    then
      ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD  >> $CREATE_FILE 2>&1
    else
      echo "DoS 공격에 취약한 서비스가 존재하지 않음" >> $CREATE_FILE 2>&1
  fi
fi
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  
  echo "■ /etc/xinetd.d 내용 " >> $CREATE_FILE 2>&1
  echo "------------------------" >> $CREATE_FILE 2>&1
if [ -d /etc/xinetd.d ]; then
  if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
    then
      for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
      do
        echo " $VVV 파일" >> $CREATE_FILE 2>&1
        cat /etc/xinetd.d/$VVV | grep -i "disable" >> $CREATE_FILE 2>&1
        echo "   " >> $CREATE_FILE 2>&1
      done
    else
      echo "xinetd.d 디렉터리에 DoS에 취약한 서비스 파일이 없습니다" >> $CREATE_FILE 2>&1
  fi
fi
  echo " " >> $CREATE_FILE 2>&1


  echo " " > service.nanum

  if [ -f /etc/inetd.conf ]
    then
      if [ `cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | wc -l ` -eq 0 ]
        then
          echo "양호" >> service.nanum
        else
          echo "취약" >> service.nanum
      fi
    else
      echo "양호" >> service.nanum
  fi

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
        then
          for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
          do
            if [ `cat /etc/xinetd.d/$VVV | grep -i "disable" | grep -i "no" | wc -l` -gt 0 ]
              then
                echo "취약" >> service.nanum
              else
                echo "양호" >> service.nanum
            fi
          done
        else
          echo "양호" >> service.nanum
      fi
    else
      echo "양호" >> service.nanum
  fi


  if [ `cat service.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_23. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_23. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  rm -rf service.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_24() {
  echo -n "U_24. NFS 서비스 비활성화  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_24. NFS 서비스 비활성화 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "▶ 점검기준 : NFS 서비스 관련 데몬이 비활성화 되어 있는 경우 양호" >> $CREATE_FILE 2>&1 
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1 
  echo " " >> $CREATE_FILE 2>&1 
 
  echo "① NFS Server Daemon(nfsd)확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1

  if [ `ps -ef | grep "nfsd" | egrep -v "statdaemon|automountd|emi" | grep -v "grep" | wc -l` -gt 0 ] 
    then
      ps -ef | grep "nfsd" | egrep -v "statdaemon|automountd|emi" | grep -v "grep" >> $CREATE_FILE 2>&1
      echo "취약" >> nfs-A.nanum
		echo "☞ NFS Service Enable" >> $CREATE_FILE 2>&1
    else
      echo "☞ NFS Service Disable" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  echo "② NFS Client Daemon(statd,lockd)확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1

  if [ `ps -ef | egrep "statd|lockd" | egrep -v "grep|emi|statdaemon|dsvclockd" | wc -l` -gt 0 ] 
    then
      ps -ef | egrep "statd|lockd" | egrep -v "grep|emi|statdaemon|dsvclockd" >> $CREATE_FILE 2>&1
      echo "취약" >> nfs-A.nanum
    else
      echo "☞ NFS Client(statd,lockd) Disable" >> $CREATE_FILE 2>&1
  fi


  echo " " >> $CREATE_FILE 2>&1


  if [ `cat nfs-A.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_24. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_24. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  rm -rf nfs-A.nanum
 
  result="완료" 
  echo " " >> $CREATE_FILE 2>&1 
  echo " " >> $CREATE_FILE 2>&1 
  echo "[$result]" 
  echo " " 
}


U_25() {
  echo -n "U_25. NFS 접근통제  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_25. NFS 접근통제 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : NFS 서비스를 사용하지 않거나, 사용 시 everyone 공유를 제한한 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

   ps -ef | grep "nfsd" | egrep -v "grep|statdaemon|automountd" | grep -v "grep" >> $CREATE_FILE 2>&1  #20160106-01 
  echo " " >> $CREATE_FILE 2>&1 
   
  if [ `ps -ef | grep "nfsd" | egrep -v "grep|statdaemon|automountd" | grep -v "grep" | wc -l` -eq 0 ] 
    then
		  echo "☞ NFS Service Disable" >> $CREATE_FILE 2>&1
		  echo " " >> $CREATE_FILE 2>&1 
		  echo "★ U_25. 결과 : 양호" >> $CREATE_FILE 2>&1 
	else 
		if [ -f /etc/exports ]; then
			echo "/etc/exports 파일의 내용" >> $CREATE_FILE 2>&1
			if [ `cat /etc/exports | wc -l` -ge 1 ]; then
				cat /etc/exports  >> $CREATE_FILE 2>&1 
				echo " " >> $CREATE_FILE 2>&1
				echo "★ U_25. 결과 : 수동점검" >> $CREATE_FILE 2>&1 
			else
				echo "/etc/exports 파일의 내용없음" >> $CREATE_FILE 2>&1
				echo " " >> $CREATE_FILE 2>&1
				echo "★ U_25. 결과 : 취약" >> $CREATE_FILE 2>&1 
			fi
		else 
			echo "/etc/exports 파일이 존재하지 않습니다"  >> $CREATE_FILE 2>&1
			echo " " >> $CREATE_FILE 2>&1			
			echo "★ U_25. 결과 : 취약" >> $CREATE_FILE 2>&1 
		fi 
	fi 
	
	rm -rf nfs_export.txt
	
  result="완료" 
  echo " " >> $CREATE_FILE 2>&1 
  echo " " >> $CREATE_FILE 2>&1 
  echo "[$result]" 
  echo " " 

}


U_26() {
  echo -n "U_26. automountd 제거  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_26. automountd 제거 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : automountd 서비스가 비활성화 되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "☞ Automount 데몬 확인 " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  ps -ef | egrep 'automountd|autofs' | grep -v "grep" | egrep -v "grep|statdaemon|emi" >> $CREATE_FILE 2>&1

  echo " " >> $CREATE_FILE 2>&1
 # ls -al /etc/rc*.d/* | grep -i "auto" | grep "/S" >> $CREATE_FILE 2>&1

  echo " " >> $CREATE_FILE 2>&1

  if [ `ps -ef | egrep 'automountd|autofs' | grep -v "grep" | egrep -v "grep|statdaemon|emi"  | wc -l` -eq 0 ]
    then
      echo "automount 데몬이 없습니다." >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1


  if [ `ps -ef | egrep 'automountd|autofs' | grep -v "grep" | egrep -v "grep|statdaemon|emi" | wc -l` -eq 0 ]
    then
      echo "★ U_26. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_26. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_27() {
  echo -n "U_27. RPC 서비스 확인  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_27. RPC 서비스 확인 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 불필요한 RPC 서비스가 비활성화 되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1


  SERVICE_INETD="rpc.cmsd|rpc.ttdbserverd|sadmind|ruserd|walld|sprayd|rstatd|rpc.nisd|rexd|rpc.pcnfsd|rpc.statd|rpc.ypupdated|rpc.rquotad|kcms_server|cachefsd"

  echo "■ inetd.conf 파일에서 RPC 관련 서비스 상태" >> $CREATE_FILE 2>&1
  echo "---------------------------------------------- " >> $CREATE_FILE 2>&1
	if [ -f /etc/inetd.conf ]
  	then
	    cat /etc/inetd.conf | grep -v "^ *#" | egrep $SERVICE_INETD >> $CREATE_FILE 2>&1
	  else
	    echo "/etc/inetd.conf 파일 존재하지 않음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  

  echo "■ /etc/xinetd.d 서비스" >> $CREATE_FILE 2>&1
  echo "--------------------------" >> $CREATE_FILE 2>&1

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD | wc -l` -eq 0 ]
        then
          echo "/etc/xinetd.d RPC 서비스가 없음" >> $CREATE_FILE 2>&1
        else
          ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD >> $CREATE_FILE 2>&1
      fi
    else
      echo "/etc/xinetd.d 디렉토리가 존재하지 않습니다. " >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "■ /etc/xinetd.d 내용 " >> $CREATE_FILE 2>&1
  echo "---------------------" >> $CREATE_FILE 2>&1
if [ -d /etc/xinetd.d ]; then
  if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
    then
      for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
      do
        echo " $VVV 파일" >> $CREATE_FILE 2>&1
        cat /etc/xinetd.d/$VVV | grep -i "disable" >> $CREATE_FILE 2>&1
        echo "   " >> $CREATE_FILE 2>&1
      done
    else
      echo "xinetd.d에 파일이 없습니다" >> $CREATE_FILE 2>&1
  fi
fi

  echo " " > rpc.nanum

  SERVICE_INETD="rpc.cmsd|rpc.ttdbserverd|sadmind|ruserd|walld|sprayd|rstatd|rpc.nisd|rexd|rpc.pcnfsd|rpc.statd|rpc.ypupdated|rpc.rquotad|kcms_server|cachefsd"

  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/inetd.conf ]
    then
      if [ `cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | wc -l ` -eq 0 ]
        then
          echo "양호" >> rpc.nanum
        else
          echo "취약" >> rpc.nanum
      fi
    else
      echo "양호" >> rpc.nanum
  fi

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
        then
          for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
          do
            if [ `cat /etc/xinetd.d/$VVV | grep -i "disable" | grep -i "no" | wc -l` -gt 0 ]
              then
                echo "취약" >> rpc.nanum
              else
                echo "양호" >> rpc.nanum
            fi
          done
        else
          echo "양호" >> rpc.nanum
      fi
    else
      echo "양호" >> rpc.nanum
  fi

  if [ `cat rpc.nanum | grep "취약" | wc -l` -eq 0 ]
    then
      echo "★ U_27. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_27. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  rm -rf rpc.nanum

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_28() {
  echo -n "U_28. NIS, NIS+ 점검  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_28. NIS, NIS+ 점검 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : NIS 서비스가 비활성화 되어 있거나, 필요 시 NIS+를 사용하는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  SERVICE="ypserv|ypbind|ypxfrd|rpc.yppasswdd|rpc.ypupdated"

  if [ `ps -ef | egrep $SERVICE | grep -v "grep" | wc -l` -eq 0 ]
    then
	    echo "☞ NIS, NIS+ Service Disable" >> $CREATE_FILE 2>&1
    else
	    ps -ef | egrep $SERVICE | grep -v "grep" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ `ps -ef | egrep $SERVICE | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "★ U_28. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      echo "★ U_28. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_29() {
  echo -n "U_29. tffp, talk 서비스 비활성화  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_29. tftp, talk 서비스 비활성화 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : tftp, talk, ntalk 서비스가 비활성화 되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  SERVICE_INETD="tftp|talk|ntalk"


  echo "■ inetd.conf 파일에서 tftp, talk 상태" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
	if [ -f /etc/inetd.conf ]
  	then
	    cat /etc/inetd.conf | grep -v "^ *#" | egrep $SERVICE_INETD >> $CREATE_FILE 2>&1
	  else
	    echo "/etc/inetd.conf 파일 존재하지 않음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "■ /etc/xinetd.d 서비스" >> $CREATE_FILE 2>&1
  echo "-------------------------" >> $CREATE_FILE 2>&1
 
  if [ -d /etc/xinetd.d/ ]; then
 	 if [ `ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD | wc -l` -gt 0 ]
  	  then
  	    ls -alL /etc/xinetd.d/* | egrep $SERVICE_INETD  >> $CREATE_FILE 2>&1
  	  else
   	   echo "tftp, talk 서비스가 존재하지 않음" >> $CREATE_FILE 2>&1
  	fi
  fi

  echo " " >> $CREATE_FILE 2>&1
  echo "■ /etc/xinetd.d 내용 " >> $CREATE_FILE 2>&1
  echo "-----------------------" >> $CREATE_FILE 2>&1
 if [ -d /etc/xinetd.d ]; then
  if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
    then
      for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
      do
        echo " $VVV 파일" >> $CREATE_FILE 2>&1
        cat /etc/xinetd.d/$VVV | grep -i "disable" >> $CREATE_FILE 2>&1
        echo "   " >> $CREATE_FILE 2>&1
      done
    else
      echo "xinetd.d 디렉터리에 tftp, talk, ntalk 파일이 없습니다" >> $CREATE_FILE 2>&1
  fi
 fi
  echo " " >> $CREATE_FILE 2>&1
  
  echo "■ tftp, talk, ntalk 프로세스 활성화 여부" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1

  if [ `ps -ef | egrep $SERVICE_INETD | grep -v grep | wc -l` -gt 0 ]
    then
      ps -ef | egrep $SERVICE_INETD | grep -v grep  >> $CREATE_FILE 2>&1
		echo ' ' >> service.nanum
	  echo "취약" >> service.nanum
    else
      echo "☞ tftp, talk, ntalk 프로세스가 실행중이지 않음" >> $CREATE_FILE 2>&1
	  echo "양호" >> service.nanum
  fi


  echo " " > service.nanum

  if [ -f /etc/inetd.conf ]
    then
      if [ `cat /etc/inetd.conf | grep -v '^ *#' | egrep $SERVICE_INETD | wc -l ` -eq 0 ]
        then
          echo "양호" >> service.nanum
        else
          echo "취약" >> service.nanum
      fi
    else
      echo "양호" >> service.nanum
  fi

  if [ -d /etc/xinetd.d ]
    then
      if [ `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | wc -l` -gt 0 ]
        then
          for VVV in `ls -alL /etc/xinetd.d | egrep $SERVICE_INETD | grep -v "ssf" | awk '{print $9}'`
          do
            if [ `cat /etc/xinetd.d/$VVV | grep -i "disable" | grep -i "no" | wc -l` -gt 0 ]
              then
                echo "취약" >> service.nanum
              else
                echo "양호" >> service.nanum
            fi
          done
        else
          echo "양호" >> service.nanum
      fi
    else
      echo "양호" >> service.nanum
  fi
  echo " " >> $CREATE_FILE 2>&1
	
  if [ `cat service.nanum | grep "취약" | wc -l` -eq 0 ]
    then
		echo "★ U_29. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
		echo "★ U_29. 결과 : 취약" >> $CREATE_FILE 2>&1
  fi

  rm -rf service.nanum


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

U_30() {
  echo -n "U_30. Sendmail 버전 점검  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_30. Sendmail 버전 점검 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : Sendmail 버전이 8.13.8 이상인 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① Sendmail 프로세스 확인" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
  if [ `ps -ef | grep sendmail | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "☞ Sendmail Service Disable" >> $CREATE_FILE 2>&1
    else
      ps -ef | grep sendmail | grep -v "grep" >> $CREATE_FILE 2>&1
      echo " " >> $CREATE_FILE 2>&1
   #   ls -al /etc/rc*.d/* | grep -i sendmail | grep "/S" >> $CREATE_FILE 2>&1
      echo " " >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ -f /etc/mail/sendmail.cf ]
    then
	  echo "② /etc/mail/sendmail.cf 파일 내 버전 확인" >> $CREATE_FILE 2>&1
	  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
      grep -v '^ *#' /etc/mail/sendmail.cf | grep DZ >> $CREATE_FILE 2>&1
  else if [ -f /etc/sendmail.cf ]
    then
	  echo "② /etc/sendmail.cf 파일 내 버전 확인" >> $CREATE_FILE 2>&1
	  grep -v '^ *#' /etc/sendmail.cf | grep DZ >> $CREATE_FILE 2>&1
  else
      echo "/etc/mail/sendmail.cf, /etc/sendmail.cf 파일 없음" >> $CREATE_FILE 2>&1
  fi
  fi

  echo " " >> $CREATE_FILE 2>&1
  
  if [ `ps -ef | grep sendmail | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "★ U_30. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      if [ -f /etc/mail/sendmail.cf ]
        then
          if [ `grep -v '^ *#' /etc/mail/sendmail.cf | grep -i dz | awk -F'.' '{print $2}'` -ge 14 ]
            then
					echo "★ U_30. 결과 : 양호" >> $CREATE_FILE 2>&1

        elif [ `grep -v '^ *#' /etc/mail/sendmail.cf | grep -i dz | awk -F'.' '{print $2}'` -eq 13 ]
				then
					if [ `grep -v '^ *#' /etc/mail/sendmail.cf | grep -i dz | awk -F'.' '{print $3}'` -ge 8 ]
						then
							echo "★ U_30. 결과 : 양호" >> $CREATE_FILE 2>&1
            		else
              			echo "★ U_30. 결과 : 취약" >> $CREATE_FILE 2>&1
          		fi
		
			fi
	   else if [ -f /etc/sendmail.cf ]
	     then
			  if [ `grep -v '^ *#' /etc/sendmail.cf | grep -i dz | awk -F'.' '{print $2}'` -ge 14 ]
            then
					echo "★ U_30. 결과 : 양호" >> $CREATE_FILE 2>&1

     	   elif [ `grep -v '^ *#' /etc/sendmail.cf | grep -i dz | awk -F'.' '{print $2}'` -eq 13 ]
				then
					if [ `grep -v '^ *#' /etc/sendmail.cf | grep -i dz | awk -F'.' '{print $3}'` -ge 8 ]
						then
				  			echo "★ U_30. 결과 : 양호" >> $CREATE_FILE 2>&1
            		else
              			echo "★ U_30. 결과 : 취약" >> $CREATE_FILE 2>&1
          		fi
		 	fi
       else
          echo "★ U_30. 결과 : 수동점검" >> $CREATE_FILE 2>&1
      fi
	 fi
  fi

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}



U_31() {
  echo -n "U_31. 스팸 메일 릴레이 제한  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_31. 스팸 메일 릴레이 제한 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : SMTP 서비스를 사용하지 않거나 릴레이 제한이 설정되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① Sendmail 프로세스 확인" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
  if [ `ps -ef | grep sendmail | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "☞ Sendmail Service Disable" >> $CREATE_FILE 2>&1
    else
      ps -ef | grep sendmail | grep -v "grep" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1



  echo " " >> $CREATE_FILE 2>&1

  echo "② /etc/mail/sendmail.cf 파일의 옵션 확인" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
  if [ -f /etc/mail/sendmail.cf ]
    then
      cat /etc/mail/sendmail.cf | grep "R$\*" | grep "Relaying denied" >> $CREATE_FILE 2>&1
    else
      echo "/etc/mail/sendmail.cf 파일 없음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ `ps -ef | grep sendmail | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "★ U_31. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      if [ -f /etc/mail/sendmail.cf ]
        then
          if [ `cat /etc/mail/sendmail.cf | grep -v "^#" | grep "R$\*" | grep -i "Relaying denied" | wc -l ` -gt 0 ]
            then
              echo "★ U_31. 결과 : 양호" >> $CREATE_FILE 2>&1
            else
              echo "★ U_31. 결과 : 취약" >> $CREATE_FILE 2>&1
          fi
        else
          echo "★ U_31. 결과 : 수동점검" >> $CREATE_FILE 2>&1
      fi
  fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_32() {
  echo -n "U_32. 일반사용자의 Sendmail 실행 방지  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_32. 일반사용자의 Sendmail 실행 방지 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : SMTP 서비스 미사용 또는, 일반 사용자의 Sendmail 실행 방지가 설정 된 경우 양호(restrictqrun 옵션 확인)" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① Sendmail 프로세스 확인" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
  if [ `ps -ef | grep sendmail | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "☞ Sendmail Service Disable" >> $CREATE_FILE 2>&1
    else
      ps -ef | grep sendmail | grep -v "grep" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1



  echo " " >> $CREATE_FILE 2>&1

  echo "② /etc/mail/sendmail.cf 파일의 옵션 확인" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
  if [ -f /etc/mail/sendmail.cf ]
    then
      grep -v '^ *#' /etc/mail/sendmail.cf | grep PrivacyOptions >> $CREATE_FILE 2>&1
    else
      echo "/etc/mail/sendmail.cf 파일 없음" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  if [ `ps -ef | grep sendmail | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "★ U_49. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      if [ -f /etc/mail/sendmail.cf ]
        then
          if [ `cat /etc/mail/sendmail.cf | grep -i "restrictqrun" | grep -v "#" |wc -l ` -eq 1 ]
            then
              echo "★ U_32. 결과 : 양호" >> $CREATE_FILE 2>&1
            else
              echo "★ U_32. 결과 : 취약" >> $CREATE_FILE 2>&1
          fi
        else
          echo "★ U_32. 결과  : 수동점검" >> $CREATE_FILE 2>&1
      fi
  fi

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_33() {
  echo -n "U_33. DNS 보안 버전 패치  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_33. DNS 보안 버전 패치 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : DNS 서비스를 사용하지 않거나 주기적으로 패치를 관리하고 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 영향버전 : BIND 9.0.x ~ 9.9.8, BIND 9.10.0 ~ 9.10.3"  >> $CREATE_FILE 2>&1
  echo "▶ 최신버전 : BIND 9.9.8-P2, 9.10.3-P2, 9.9.8-S3로 업데이트 " >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  DNSPR=`ps -ef | egrep -i "/named|/in.named" | grep -v "grep" | awk 'BEGIN{ OFS="\n"} {i=1; while(i<=NF) {print $i; i++}}'| grep "/" | uniq`
  DNSPR=`echo $DNSPR | awk '{print $1}'`

  if [ `ps -ef | egrep -i "/named|/in.named" | grep -v grep | wc -l` -gt 0 ]
    then
      if [ -f $DNSPR ]
        then
          echo "BIND 버전 확인" >> $CREATE_FILE 2>&1
          echo "--------------" >> $CREATE_FILE 2>&1
          $DNSPR -v | grep BIND >> $CREATE_FILE 2>&1
        else
          echo "$DNSPR 파일 없음" >> $CREATE_FILE 2>&1
      fi
    else
      echo "☞ DNS Service Disable" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1


  if [ `ps -ef | egrep -i "/named|/in.named" | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "★ U_33. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      if [ -f $DNSPR ]
        then
          if [ `$DNSPR -v | grep BIND | egrep '8.4.6 | 8.4.7 | 9.2.8-P1 | 9.3.4-P1 | 9.4.1-P1 | 9.5.0a6' | wc -l` -gt 0 ]
            then
              echo "★ U_33. 결과 : 양호" >> $CREATE_FILE 2>&1
            else
              echo "★ U_33. 결과 : 취약" >> $CREATE_FILE 2>&1
          fi
        else
          echo "★ U_33. 결과 : 수동점검" >> $CREATE_FILE 2>&1
      fi
  fi


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


U_34() {
  echo -n "U_34. DNS Zone Transfer 설정  >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_34. DNS Zone Transfer 설정 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : DNS 서비스 미사용 또는, Zone Transfer를 허가된 사용자에게만 허용한 경우 양호" >> $CREATE_FILE 2>&1
  echo "              allow-transfer 값에 none 또는 특정 IP를 설정 해주었는지 확인" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① DNS 프로세스 확인 " >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
  if [ `ps -ef | egrep -i "/named|/in.named" | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "☞ DNS Service Disable" >> $CREATE_FILE 2>&1
    else
      ps -ef | grep named | grep -v "grep" >> $CREATE_FILE 2>&1
  fi

  echo " " >> $CREATE_FILE 2>&1

  #ls -al /etc/rc*.d/* | grep -i named | grep "/S" >> $CREATE_FILE 2>&1

  echo " " >> $CREATE_FILE 2>&1

  echo "② /etc/named.conf 파일의 allow-transfer 확인" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
    if [ -f /etc/named.conf ]
      then
	    if [ `cat /etc/named.conf | grep -i 'allow-transfer' | wc -l` -eq 0 ]
		 then
		   echo "/etc/named.conf 파일 내 allow-transfer 설정 없음" >> $CREATE_FILE 2>&1
		 else
		   cat /etc/named.conf | grep 'allow-transfer' >> $CREATE_FILE 2>&1
	    fi
      else
        echo "/etc/named.conf 파일 없음" >> $CREATE_FILE 2>&1
   fi

  echo " " >> $CREATE_FILE 2>&1

  echo "③ /etc/named.boot 파일의 xfrnets 확인" >> $CREATE_FILE 2>&1
  echo "-------------------------------------- " >> $CREATE_FILE 2>&1
    if [ -f /etc/named.boot ]
      then
	    if [ `cat /etc/named.boot | grep "\xfrnets" | wc -l` -eq 0 ]
		 then
		   echo "/etc/named.boot 파일 내 xfrnets 설정 없음" >> $CREATE_FILE 2>&1
		 else
		   cat /etc/named.boot | grep "\xfrnets" >> $CREATE_FILE 2>&1
		fi
      else
        echo "/etc/named.boot 파일 없음" >> $CREATE_FILE 2>&1
    fi
	echo  " " >> $CREATE_FILE 2>&1
	
		
		 
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  if [ `ps -ef | egrep -i "/named|/in.named" | grep -v "grep" | wc -l` -eq 0 ]
    then
      echo "★ U_34. 결과 : 양호" >> $CREATE_FILE 2>&1
    else
      if [ -f /etc/named.conf ]
        then
          if [ `cat /etc/named.conf | egrep -i "\allow-transfer.*[0-256].[0-256].[0-256].[0-256].*|none" | grep -v "#" | wc -l` -eq 0 ]
            then
              echo "★ U_34. 결과 : 취약" >> $CREATE_FILE 2>&1
            else
              echo "★ U_34. 결과 : 양호" >> $CREATE_FILE 2>&1
          fi
        else
          if [ -f /etc/named.boot ]
            then
              if [ `cat /etc/named.boot | egrep -i "\xfrnets.*[0-256].[0-256].[0-256].[0-256].*|none" | grep -v "#" | wc -l` -eq 0 ]
                then
                  echo "★ U_34. 결과 : 취약" >> $CREATE_FILE 2>&1
                else
                  echo "★ U_34. 결과 : 양호" >> $CREATE_FILE 2>&1
              fi
           else
              echo "★ U_34. 결과 : 수동점검" >> $CREATE_FILE 2>&1
          fi
      fi
  fi

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

# 패치 및 로그관리

U_35() {
  echo -n "U_35. 최신 보안패치 및 벤더 권고사항 적용 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_35. 최신 보안패치 및 벤더 권고사항 적용 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 패치 적용 정책을 수립하여 주기적으로 패치를 관리하고 있는 경우 양호(담당자 인터뷰를 통해 확인)" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  confdir="/bin/rpm /usr/bin/rpm /usr/bin/apt-get"
	
	for file in $confdir
	do
		if [ -f $file ]; then
			if [ `ls -l $file | grep -o rpm | wc -l` -gt 0 ]; then
				rpm -qa | sort >> $CREATE_FILE 2>&1
  			else
				dpkg -l >> $CREATE_FILE 2>&1
			fi
		fi
	done
  
  echo " " >> $CREATE_FILE 2>&1
  echo "★ U_35. 결과 : 수동점검" >> $CREATE_FILE 2>&1


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

U_36() {
  echo -n "U_36. 로그의 정기적 검토 및 보고 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "U_36. 로그의 정기적 검토 및 보고 " >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 로그 기록의 검토, 분석, 리포트 작성 및 보고 등이 정기적으로 이루어지는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  
  echo "☞ 관리파트 진단결과 반영" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "★ U_36. 결과 : 수동점검" >> $CREATE_FILE 2>&1


  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


# 계정관리
U_01
U_02
U_03
U_04
U_05
# 파일 및 디렉토리 관리
U_06
U_07
U_08
U_09
U_10
U_11
U_12
U_13
U_14
U_15
U_16
U_17
U_18
U_19
# 서비스 관리
U_20
U_21
U_22
U_23
U_24
U_25
U_26
U_27
U_28
U_29
U_30
U_31
U_32
U_33
U_34
# 패치 및 로그관리
U_35
U_36




echo "☞ 진단작업이 완료되었습니다. 수고하셨습니다!"

# "***************************************  전체 결과물 파일 생성 시작  ***********************************"

_HOSTNAME=`hostname`
CREATE_FILE_RESULT="Linux__"${_HOSTNAME}"__result".txt
#CREATE_FILE_RESULT=`hostname`"_"`date +%m%d`.txt
echo > $CREATE_FILE_RESULT

echo " "

# "***************************************  전체 결과물 파일 생성 끝 **************************************"

# "**************************************** 진단 결과만 출력 시작 *****************************************"

#echo "▶ 진단결과 ◀" > `hostname`_result.txt 2>&1
#echo " " >> `hostname`_result.txt 2>&1

#cat $CREATE_FILE | egrep '양호|취약|수동점검|해당없음' | grep '★ ' >> `hostname`_result.txt 2>&1

#echo " " >> `hostname`_result.txt 2>&1

# "**************************************** 진단 결과만 출력 끝 *******************************************"
cat $CREATE_FILE >> $CREATE_FILE_RESULT 2>&1


rm -Rf list.txt
rm -Rf result.txt
rm -Rf telnetps.nanum ftpps.nanum



rm -Rf $CREATE_FILE 2>&1
