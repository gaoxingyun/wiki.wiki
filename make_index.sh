WIKI_ROOT_DIR=`pwd`
echo $WIKI_ROOT_DIR
HOME_FILE=$WIKI_ROOT_DIR/Home.md
echo "" >  $HOME_FILE
# 查看目录
FIRST_DIR=`ls -F | grep '/$' | awk -F '/' '{printf $1"\n"}'`
echo $FIRST_DIR

for dir in $FIRST_DIR
do
echo $dir
cd $dir

# 生成目录结果
ls -F | grep '/$' | awk -F '/' '{printf $1"\n"}' |  awk -F '.' '{printf "- ["$1"]('$dir'/"$1")\n"}' > ../$dir.md

echo "" >>  $HOME_FILE
echo "## $dir" >>  $HOME_FILE
echo "" >>  $HOME_FILE
ls -F | grep '/$' | awk -F '/' '{printf $1"\n"}' |  awk -F '.' '{printf "- ["$1"]('$dir'/"$1")\n"}' >> $HOME_FILE

SUB_DIR_TEMP=`ls -F | grep '/$' | awk -F '/' '{printf $1"\n"}'`

for sub_dir in $SUB_DIR_TEMP
do
echo $sub_dir
cd $sub_dir
ls -l | grep -v total | awk '{printf $9"\n"}'  |  awk -F '.' '{printf "- ["$1"]('$sub_dir'/"$1")\n"}' > ../$sub_dir.md

echo "" >>  $HOME_FILE
echo "#### $sub_dir" >> $HOME_FILE
echo "" >>  $HOME_FILE
ls -l | grep -v total | awk '{printf $9"\n"}'  |  awk -F '.' '{printf "- ["$1"]('$dir'/'$sub_dir'/"$1")\n"}' >> $HOME_FILE

cd ../
done

done

# 目录拼接链接
#ls -F | grep '/$' | awk -F '/' '{printf $1"\n"}' |  awk -F '.' '{printf "- ["$1"]("$1")""\n"}'

# 拼接链接
#ls -l | grep -v total | awk '{printf $9"\n"}' | awk -F '.' '{printf "- ["$1"]("$1")""\n"}'
