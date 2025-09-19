.class public interface abstract Lcom/yanhua/rong_yun_server/IRongYunServer;
.super Ljava/lang/Object;
.source "IRongYunServer.java"


# virtual methods
.method public abstract acceptFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract addFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract addGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract banGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract confineGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract createGroup(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract delFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract deleteGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract downloadFile(ILjava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getBrandList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getForgetCaptcha(Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getFriendCheckList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getFriendList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getFriendListSyn(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract getGroupInfo(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getGroupInfoSyn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract getGroupList(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getGroupListSyn(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract getGroupMembers(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getLoginCaptcha(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getRegCaptcha(Ljava/lang/String;IILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getRegNetCaptchaIcon(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getRongYunToken(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getRongYunTokenSyn(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract getSalesmenList(ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getServiceList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getTechniciansList(ZLcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getUserOpenid(ILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getUserPersonalInfo(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getUserPersonalInfoSyn(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public abstract getUserTechInfo(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract getZoneList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract groupMemberManager(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract liftBanGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract liftConfineGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract modifyBrands(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;",
            ")V"
        }
    .end annotation
.end method

.method public abstract modifyGetCaptchaDev(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract modifyServices(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;",
            ")V"
        }
    .end annotation
.end method

.method public abstract rejectFriend(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract resetLoginPassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract searchGroupMember(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract searchUser(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract searchUserDetailInfo(Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract setGroupOwner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract updateUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract uploadAvatar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract userLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method

.method public abstract userRegister(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end method
