.class public interface abstract Lcom/yanhua/femv2/sqlite/IDBFunctions;
.super Ljava/lang/Object;
.source "IDBFunctions.java"


# virtual methods
.method public abstract bannedGroupMembers(I[IZ)I
.end method

.method public abstract confinementGroupMembers(I[IZ)I
.end method

.method public abstract deleteFastTrans([I)I
.end method

.method public abstract deleteGroupInfo([I)I
.end method

.method public abstract deleteGroupMembers(I[I)I
.end method

.method public abstract dropTables(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;)V
.end method

.method public abstract getAddedGroupInfoList(I)Lorg/json/JSONArray;
.end method

.method public abstract getAdeptsList([I)Lorg/json/JSONArray;
.end method

.method public abstract getFastTransFlag(I)I
.end method

.method public abstract getFriendList(I)Lorg/json/JSONArray;
.end method

.method public abstract getGroupInfo(I)Lorg/json/JSONObject;
.end method

.method public abstract getGroupInfoList(ZI)Lorg/json/JSONArray;
.end method

.method public abstract getGroupMemberLimitStatus(II)Lorg/json/JSONObject;
.end method

.method public abstract getGroupMembers(I)Lorg/json/JSONArray;
.end method

.method public abstract getGroupMembers(IZ)Lorg/json/JSONArray;
.end method

.method public abstract getLoginInfo(I)Lorg/json/JSONObject;
.end method

.method public abstract getLoginInfoList()Lorg/json/JSONArray;
.end method

.method public abstract getMakeFriendList(I)Lorg/json/JSONArray;
.end method

.method public abstract getMemberLimitList(I)Lorg/json/JSONArray;
.end method

.method public abstract getRole(I)I
.end method

.method public abstract getServicesList([I)Lorg/json/JSONArray;
.end method

.method public abstract getUserAdeptsList(I)Lorg/json/JSONArray;
.end method

.method public abstract getUserIdByRole(I)Lorg/json/JSONArray;
.end method

.method public abstract getUserInfo(I)Lorg/json/JSONObject;
.end method

.method public abstract getUserInfo(Ljava/lang/String;)Lorg/json/JSONObject;
.end method

.method public abstract getUserInfoList(I)Lorg/json/JSONArray;
.end method

.method public abstract getUserRelation(II)I
.end method

.method public abstract getUserServiceInfo(I)Lorg/json/JSONObject;
.end method

.method public abstract getUserServicesList(I)Lorg/json/JSONArray;
.end method

.method public abstract insertAdept(ILjava/lang/String;Ljava/lang/String;)J
.end method

.method public abstract insertAndSynUserAdepts(I[I)J
.end method

.method public abstract insertAndSynUserServices(I[I)J
.end method

.method public abstract insertFastTrans(II)J
.end method

.method public abstract insertGroupInfo(IILjava/lang/String;Ljava/lang/String;I)J
.end method

.method public abstract insertGroupMembers(I[I)J
.end method

.method public abstract insertLoginInfo(IILjava/lang/String;Ljava/lang/String;I)J
.end method

.method public abstract insertRole(II)J
.end method

.method public abstract insertService(ILjava/lang/String;)J
.end method

.method public abstract insertUserInfo(ILjava/lang/String;Ljava/lang/String;)J
.end method

.method public abstract insertUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
.end method

.method public abstract insertUserRelation(III)J
.end method

.method public abstract insertUserServiceInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
.end method

.method public abstract limitGroupMembersSyn(I[I)I
.end method

.method public abstract resetFriends(ILjava/util/List;)J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)J"
        }
    .end annotation
.end method

.method public abstract resetRelation(ILandroid/util/SparseIntArray;)J
.end method

.method public abstract searchGroupMember(IILjava/lang/String;)Lorg/json/JSONObject;
.end method

.method public abstract showTableData(Ljava/lang/String;)V
.end method

.method public abstract showTableData(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
.end method

.method public abstract showTableList()V
.end method

.method public abstract synAdepts([I)J
.end method

.method public abstract synRoles(I[I)I
.end method

.method public abstract synServices([I)J
.end method

.method public abstract updateGroupInfo(ILjava/lang/String;Ljava/lang/Object;)I
.end method

.method public abstract updateLoginPassword(ILjava/lang/String;)I
.end method

.method public abstract updateUserInfo(ILjava/lang/String;Ljava/lang/Object;)I
.end method

.method public abstract updateUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J
.end method

.method public abstract updateUserServiceInfo(ILjava/lang/String;Ljava/lang/String;)I
.end method
