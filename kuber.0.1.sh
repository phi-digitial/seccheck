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

CREATE_FILE=`hostname`"__result".txt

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
netstat -anp | egrep -i "LISTEN|ESTABLISHED" >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "#################################  네트워크 현황 ###############################" >> $CREATE_FILE 2>&1
netstat -rn >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 프로세스 현황 ###############################" >> $CREATE_FILE 2>&1
ps -ef >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "################################## 사용자 환경 #################################" >> $CREATE_FILE 2>&1
env >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1
echo " " >> $CREATE_FILE 2>&1

echo "####################################   Kernel Information   ##################################" >> $CREATE_FILE 2>&1
echo "☞ /proc/version 파일 내용"   >> $CREATE_FILE 2>&1
cat /proc/version                   >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "☞ /etc/*-release  파일 내용" >> $CREATE_FILE 2>&1
cat /etc/*-release                  >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "kube-controller-manager.yaml 파일" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/manifests/kube-controller-manager.yaml ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/manifests/kube-controller-manager.yaml >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/manifests/kube-controller-manager.yaml >> $CREATE_FILE 2>&1
fi
			
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/manifests/kube-apiserver.yaml" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/manifests/kube-apiserver.yaml ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/manifests/kube-apiserver.yaml >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/manifests/kube-apiserver.yaml >> $CREATE_FILE 2>&1
fi
	
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/manifests/kube-scheduler.yaml" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/manifests/kube-scheduler.yaml ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/manifests/kube-scheduler.yaml >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/manifests/kube-scheduler.yaml >> $CREATE_FILE 2>&1
fi
	
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/manifests/kube_scheduler.yaml 파일" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/manifests/kube_scheduler.yaml ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/manifests/kube_scheduler.yaml >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/manifests/kube_scheduler.yaml >> $CREATE_FILE 2>&1
fi
	
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/manifests/etcd.yaml 파일" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/manifests/etcd.yaml ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/manifests/etcd.yaml >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/manifests/etcd.yaml >> $CREATE_FILE 2>&1
fi
	
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /var/lib/etcd 디렉토리" >> $CREATE_FILE 2>&1
if [ -d /var/lib/etcd ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /var/lib/etcd >> $CREATE_FILE 2>&1
fi
	
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/admin.conf 파일" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/admin.conf ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/admin.conf >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/admin.conf >> $CREATE_FILE 2>&1
fi
		
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/scheduler.conf 파일" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/scheduler.conf ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/scheduler.conf >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/scheduler.conf >> $CREATE_FILE 2>&1
fi
		
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/controller-manager.conf 파일" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/controller-manager.conf ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/controller-manager.conf >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/controller-manager.conf >> $CREATE_FILE 2>&1
fi
			
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/pki 디렉토리" >> $CREATE_FILE 2>&1
if [ -d /etc/kubernetes/pki ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/pki >> $CREATE_FILE 2>&1
		echo "crt파일 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/pki/*.crt >> $CREATE_FILE 2>&1
		echo "key파일 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/pki/*.key >> $CREATE_FILE 2>&1
fi


echo "##############################################################################"
echo "##############################################################################"	>> $CREATE_FILE 2>&1
		
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /usr/lib/systemd/system/kubelet.service.d/10-kubeadm.conf 파일" >> $CREATE_FILE 2>&1
if [ -f /usr/lib/systemd/system/kubelet.service.d/10-kubeadm.conf ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /usr/lib/systemd/system/kubelet.service.d/10-kubeadm.conf >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /usr/lib/systemd/system/kubelet.service.d/10-kubeadm.conf >> $CREATE_FILE 2>&1
fi
		
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /var/lib/kube-proxy 디렉터리" >> $CREATE_FILE 2>&1
if [ -d /var/lib/kube-proxy ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /var/lib/kube-proxy >> $CREATE_FILE 2>&1
fi
		
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /etc/kubernetes/kubelet.conf 파일" >> $CREATE_FILE 2>&1
if [ -f /etc/kubernetes/kubelet.conf ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /etc/kubernetes/kubelet.conf >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /etc/kubernetes/kubelet.conf >> $CREATE_FILE 2>&1
fi
		
	
echo " "                            >> $CREATE_FILE 2>&1
echo " "                            >> $CREATE_FILE 2>&1
echo "ls -alL /var/lib/kubelet/config.yaml 파일" >> $CREATE_FILE 2>&1
if [ -f /var/lib/kubelet/config.yaml ]
	then
		echo "권한 확인" >> $CREATE_FILE 2>&1
		ls -alL /var/lib/kubelet/config.yaml >> $CREATE_FILE 2>&1
		echo "설정 확인" >> $CREATE_FILE 2>&1
		cat /var/lib/kubelet/config.yaml >> $CREATE_FILE 2>&1
fi






echo "☞ 진단작업이 완료되었습니다. 수고하셨습니다!"
