#install dependencies for nexus( java )
yum install java-17-amazon-corretto -y

cd /opt
wget https://download.sonatype.com/nexus/3/nexus-3.86.2-01-linux-x86_64.tar.gz

mv nexus-3.86.2-01-linux-x86_64.tar.gz nexus.tar.gz
# ls -lh nexus.tar.gz
tar -zxvf nexus.tar.gz

# tar -zxvf nexus-3.86.2-01-linux-x86_64.tar.gz

useradd nexus
chown -R nexus:nexus nexus-3.86.2-01 sonatype-work
su - nexus
cd 
cd /opt/nexus-3.86.2-01/bin/
./nexus start
