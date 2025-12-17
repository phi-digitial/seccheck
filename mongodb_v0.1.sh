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
CREATE_FILE=`hostname`"_MongoDB_".txt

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
echo "o 진단일시 : `date`"																    >> $CREATE_FILE 2>&1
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

echo "################################## 프로세스 현황 ###############################" >> $CREATE_FILE 2>&1
ps -ef >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 사용자 환경 #################################" >> $CREATE_FILE 2>&1
env >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1
#mongodb 관련 변수 셋팅

echo -n " ([Enter DB Name]) : "
read dbname 
echo DB Name : $dbname
echo -n " ([Enter DB User Name]) : "
read dbusername 
echo DB User Name : $dbusername
echo -n " ([Enter DB User Password]) : "
read dbuserpassword 
echo DB User Password : $dbuserpassword




MG_01() {
  echo -n "MG_01. 불필요한 데이터베이스 및 테이블 제거 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_01. 불필요한 데이터베이스 및 테이블 제거" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 진단 기준 : 운영에 불필요한 데이터베이스, collection이 존재하지 않는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
#추후 존재하는 dbs에 대한 collection 전체 확인 기능 추가

  echo "① 존재하는 데이터베이스 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  mongosh $dbname --username $dbusername --password $dbuserpassword --quiet --eval 'show dbs'  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo "② 존재하는 collection 확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  mongosh $dbname --username $dbusername --password $dbuserpassword --quiet --eval 'show collections'  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ MG_01. 결과 : 수동점검" >> $CREATE_FILE 2>&1
   
  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


MG_02() {
  echo -n "MG_02. 불필요한 계정 제거 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_02. 불필요한 계정 제거" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 운영에 불필요한 계정이 존재하지 않는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
#추후 존재하는 dbs에 대한 users 전체 확인 기능 추가

  echo "존재하는 계정 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  mongosh $dbname --username $dbusername --password $dbuserpassword --quiet --eval 'show users'  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  
  echo "★ MG_02. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

MG_03() {
  echo -n "MG_03. 데몬 실행시 인증 옵션 사용 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_03. 데몬 실행시 인증 옵션 사용" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 데몬 또는 conf파일에 auth가 명시되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① mongod 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  ps -ef | grep mongod  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  if [ -f /etc/mongod.conf ]
    then
	  echo "② /etc/mongod.conf 확인" >> $CREATE_FILE 2>&1
      echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
      cat /etc/mongod.conf | grep auth >> $CREATE_FILE 2>&1
  fi
  echo "★ MG_03. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

MG_04() {
  echo -n "MG_04. 관리자 계정 생성 여부 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_04. 관리자 계정 생성 여부" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 관리자 계정이 생성되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
#추후 존재하는 dbs에 대한 users 전체 확인 기능 추가

  echo "관리자 계정 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  mongosh $dbname --username $dbusername --password $dbuserpassword --quiet --eval 'show users'  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  
  echo "★ MG_04. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

#접근제어 및 서비스 관리

MG_05() {
  echo -n "MG_05. 주요 실행 및 설정 파일 권한 관리 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_05. 주요 실행 및 설정 파일 권한 관리" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 실행파일 및 설정파일의 소유자 및 그룹이 별도의 계정 소유며 750이하의 권한일 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "① 실행파일 권한 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  ls -al /usr/bin | grep mongo  >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo "② 설정파일 권한 확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  if [ -f /etc/mongod.conf ]
    then
	  echo "/etc/mongod.conf 확인" >> $CREATE_FILE 2>&1
      echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
      ls -al /etc/mongod.conf >> $CREATE_FILE 2>&1
	else
	  echo "/etc/mongod.conf 파일이 존재하지 않습니다."
  fi
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ MG_05. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}


MG_06() {
  echo -n "MG_06. http, interface 접근 통제 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_06. http, interface 접근 통제" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 해당 http://주소:포트번호로 접근했을 때, 인증창이 호라성화된 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "MG_03의 auth설정 현황 확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo "★ MG_06. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

MG_07() {
  echo -n "MG_07. 데이터베이스 접근 제한 설정 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_07. 데이터베이스 접근 제한 설정" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 인가된 IP만 접근가능하도록 설정되어 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "bind ip 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  if [ -f /etc/mongod.conf ]
    then
	  echo "/etc/mongod.conf 확인" >> $CREATE_FILE 2>&1
      echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
      cat /etc/mongod.conf | grep bind >> $CREATE_FILE 2>&1
	else
	  echo "/etc/mongod.conf 파일이 존재하지 않습니다."
  fi
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ MG_07. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

MG_08() {
  echo -n "MG_08. 데이터베이스에 대해 최신 보안패치와 벤더 권고사항 적용 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_08. 데이터베이스에 대해 최신 보안패치와 벤더 권고사항 적용" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 최신 버전을 사용하고 있거나 벤더의 권고사항을 적용하고 있거나 패치가 공표되었을 때 적용여부를 결정하여 적용할 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "현재 버전 확인 " >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  mongod -version >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ MG_08. 결과 : 수동점검" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

MG_09() {
  echo -n "MG_09. 데이터베이스에 접근, 변경, 삭제 감사 기록 및 백업 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"
  echo "##############################################################################" >> $CREATE_FILE 2>&1
  echo "MG_09. 데이터베이스에 접근, 변경, 삭제 감사 기록 및 백업" >> $CREATE_FILE 2>&1
  echo "##############################################################################" >> $CREATE_FILE 2>&1

  echo "▶ 점검기준 : 감사 로그 기록을 기관 정책에 맞게 시행하고 있으며, 백업 정책대로 주기적으로 백업을 하고 있는 경우 양호" >> $CREATE_FILE 2>&1
  echo "▶ 시스템 현황" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1

  echo "로그 설정 확인" >> $CREATE_FILE 2>&1
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  if [ -f /etc/mongod.conf ]
    then
	  echo "/etc/mongod.conf 확인" >> $CREATE_FILE 2>&1
      echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
      cat /etc/mongod.conf >> $CREATE_FILE 2>&1
	else
	  echo "/etc/mongod.conf 파일이 존재하지 않습니다."
  fi
  echo "------------------------------------------------------------------------------" >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1  
  echo " " >> $CREATE_FILE 2>&1 
  
  echo "★ MG_09. 결과 : 인터뷰" >> $CREATE_FILE 2>&1

  result="완료"
  echo " " >> $CREATE_FILE 2>&1
  echo " " >> $CREATE_FILE 2>&1
  echo "[$result]"
  echo " "
}

MG_01
MG_02
MG_03
MG_04
MG_05
MG_06
MG_07
MG_08
MG_09




echo "☞ 진단작업이 완료되었습니다. 수고하셨습니다!"

# "***************************************  전체 결과물 파일 생성 시작  ***********************************"


#20160105-01 : U-03 pam_tally2.so 점검 내용 추가 ,  임계값 5 이하 양호 판단 수정 
#20160105-02 : U-22 rsyslog 점검 내용 추가  
#20160106-01 : U-26 점검방법 수정 
#20160106-02 : 점검 방법 수정
#20160106-03 : 점검 방법 수정 
#20160106-01 : 점검 방법 전체 수정 
