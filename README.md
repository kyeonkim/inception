# note
	
    pip : python package manager
    
    mount : 마운트(mount)는 컴퓨터 과학에서 저장 장치에 접근할 수 있는 경로를 디렉터리 구조에
    편입시키는 작업을 말한다.
    
# docker note

- 컨테이너 삭제 시 유의사항
>  컨테이너를 삭제한다는 건 컨테이너에서 생성된 파일이 사라진다는 뜻이다.
데이터베이스라면 그동안 쌓였던 데이터가 모두 사라진다는 것이고 
웹 어플리케이션이라면 그동안 사용자가 업로드한 데이터가 모두 사라진다는 것이다. 
이런 상황을 방지하기 위해 컨테이너 삭제시 유지해야하는 데이터는 반드시 컨테이너 내부가 아닌 외부 스토리지에 저장해야한다. 
**가장 좋은 방법은 AWS S3같은 클라우드 서비스를 이용하는 것이고 그렇지 않으면 데이터 볼륨(Data volumes)을 컨테이너에 추가해서 사용해야한다.** 
데이터 볼륨을 사용하면 해당 디렉토리는 컨테이너와 별도로 저장되고 컨테이너를 삭제해도 데이터가 지워지지 않는다.

# wordpress note

	- WordPress Multisite works only on ports 80 and 443

# mariadb note
	
    - docker 에서 실행중인 mariadb(컨테이너)로 접속 명령어 : docker exec -it [컨테이너 id] /bin/bash(컨테이너 id 확인 : docker ps)
    - mariadb에 root 계정으로 접속 : mysql -u root -p
    - mariadb에 데이터베이스 확인 : show databases;
    - 데이터베이스 선택 : use [database name];
    - 데이터베이스 테이블 관련(https://dalkongzzang.tistory.com/26)

# docker cli

	docker exec [OPTIONS] CONTAINER COMMAND [ARG...] : 실행중인 컨테이너에 명령을 내림

	docker logs [OPTIONS] CONTAINER : 해당 컨테이너 log 확인 (실시간으로도 확인이 가능하다)

	docker rm [OPTIONS] CONTAINER [CONTAINER...] : 해당 컨테이너 삭제
    
	docker rm -v $(docker ps -a -q -f status=exited) : 명령어를 입력하면 중지된 컨테이너 ID를 가져와서 한번에 삭제
    
    docker volume rm -f $(sudo docker volume ls -q) : local에 남아있는 volume 전체 제거

    docker image prune -a : docker 에 생성된 이미지 전부 제거

##### 볼륨 삭제 시 사용중인 컨테이너라고 뜰 때

    중단되었지만 docker ps -a 을 써보면 중단만 되고 컨테이너들이 남아있는 것을 볼 수 있다. 볼륨을 제거하기 위해서는 컨테이너가 남아있으면 안되므로
    
    docker container prune 
    
    명령어를 이용하여 중단된 컨테이너들도 다 지워줘야한다.
    
    
# docker image cli

	docker image ls : list local images
    
    docker rmi [OPTIONS] IMAGE [IMAGE...] : 해당 이미지 삭제
    
    docker pull [OPTIONS] NAME[:TAG|@DIGEST] : 최신 버전으로 업데이트하고 싶을 때
    
# docker compose cli
	
    docker compsoe up : compose start
    
    docker compose down : compose stop
    
    docker compose up -d : compose background start
    
    docker compose stop : compose background stop
    
    docker compose ps : 현재 실행 중인 iamges 보여준다.

# docker compose yml 임의의 외부 스토리지 저장

    예를 들어, wordpress 를 사용한다고 하면

    wordpress:
        image: wordpress:latest
        restart: always
        env_file: .env
        ports:
            - 9000:80
        volumes:
            - wp_data:/var/www/html
        ...
    
    다음과 같이 작성할 수 있는데 volumes 항목에서 외부 스토리지를 보면  wp_data 로 돼있는 것을 확인할 수 있다.
    내가 정한 스토리지를 변수화 시켜서 사용할 수 있는데 같은 yml 파일 안에 다음과 같이 작성하면 된다.

    volumes:
        wp_data:
            driver: local
            driver_opts:
                type: none
                device: '/home/kyeonkim/inception/composetest2_wordpress-mariadb/my_wordpress'
                o: bind
    
    여기서 중요한 건 device 인데 내가 저장한 공간에 폴더를 미리 만들어두고 절대경로로 해당 폴더를 지정해주면 해당 경로에 해당 이미지에서 나오는 파일들이 저장된다. 이는 이미지를 삭제해도 남아있기에 보관에 용이하다.
    
# docker compose 설정 시 주의 항목
## 1. jaejkim
    근데 저렇게 만들면 이미지가 '경로/이름' 식으로 나오거든요?
    ex) src/require/nginx : latest
    이런식으로 나오는데 평가지에 컨테이너 이름이 서비스 이름과 같아야 한다.는부분에서 디렉터리가 써있다고 fail주는 사람이 있대요. pull-policy를 사용하시길...