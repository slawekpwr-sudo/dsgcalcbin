.class public Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;
.super Ljava/lang/Object;
.source "GroupMemberManageEventInfo.java"


# static fields
.field public static final JSK_A_ICON:Ljava/lang/String; = "operatorIcon"

.field public static final JSK_A_ID:Ljava/lang/String; = "operatorId"

.field public static final JSK_A_NAME:Ljava/lang/String; = "operatorName"

.field public static final JSK_G_ICON:Ljava/lang/String; = "groupIcon"

.field public static final JSK_G_ID:Ljava/lang/String; = "groupId"

.field public static final JSK_G_MB:Ljava/lang/String; = "memberCount"

.field public static final JSK_G_NAME:Ljava/lang/String; = "groupName"

.field public static final JSK_REASON:Ljava/lang/String; = "reason"

.field public static final JSK_STATE:Ljava/lang/String; = "state"

.field public static final JSK_U_ICON:Ljava/lang/String; = "userIcon"

.field public static final JSK_U_ID:Ljava/lang/String; = "userId"

.field public static final JSK_U_NAME:Ljava/lang/String; = "userName"

.field public static final JSK_U_NKN:Ljava/lang/String; = "userNickName"


# instance fields
.field private aIcon:Ljava/lang/String;

.field private aId:I

.field private aName:Ljava/lang/String;

.field private eventType:Ljava/lang/String;

.field private gIcon:Ljava/lang/String;

.field private gId:I

.field private gMemberCount:I

.field private gName:Ljava/lang/String;

.field private reason:Ljava/lang/String;

.field private state:I

.field private uIcon:Ljava/lang/String;

.field private uId:I

.field private uName:Ljava/lang/String;

.field private uNikeName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->eventType:Ljava/lang/String;

    .line 169
    iput p2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gId:I

    .line 170
    iput-object p3, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gName:Ljava/lang/String;

    .line 171
    iput-object p4, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gIcon:Ljava/lang/String;

    .line 172
    iput p5, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gMemberCount:I

    .line 173
    iput p6, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aId:I

    .line 174
    iput-object p7, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aName:Ljava/lang/String;

    .line 175
    iput-object p8, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aIcon:Ljava/lang/String;

    .line 176
    iput p9, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uId:I

    .line 177
    iput-object p10, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uName:Ljava/lang/String;

    .line 178
    iput-object p11, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uNikeName:Ljava/lang/String;

    .line 179
    iput-object p12, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uIcon:Ljava/lang/String;

    .line 180
    iput p13, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->state:I

    .line 181
    iput-object p14, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->reason:Ljava/lang/String;

    return-void
.end method

.method private CSNN(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method


# virtual methods
.method public getEventType()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->eventType:Ljava/lang/String;

    return-object v0
.end method

.method public getReason()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->reason:Ljava/lang/String;

    return-object v0
.end method

.method public getState()I
    .locals 1

    .line 154
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->state:I

    return v0
.end method

.method public getaIcon()Ljava/lang/String;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getaId()I
    .locals 1

    .line 98
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aId:I

    return v0
.end method

.method public getaName()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aName:Ljava/lang/String;

    return-object v0
.end method

.method public getgIcon()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getgId()I
    .locals 1

    .line 66
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gId:I

    return v0
.end method

.method public getgMemberCount()I
    .locals 1

    .line 90
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gMemberCount:I

    return v0
.end method

.method public getgName()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gName:Ljava/lang/String;

    return-object v0
.end method

.method public getuIcon()Ljava/lang/String;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getuId()I
    .locals 1

    .line 122
    iget v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uId:I

    return v0
.end method

.method public getuName()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uName:Ljava/lang/String;

    return-object v0
.end method

.method public getuNikeName()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uNikeName:Ljava/lang/String;

    return-object v0
.end method

.method public setEventType(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->eventType:Ljava/lang/String;

    return-void
.end method

.method public setReason(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->reason:Ljava/lang/String;

    return-void
.end method

.method public setState(I)V
    .locals 0

    .line 158
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->state:I

    return-void
.end method

.method public setaIcon(Ljava/lang/String;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aIcon:Ljava/lang/String;

    return-void
.end method

.method public setaId(I)V
    .locals 0

    .line 102
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aId:I

    return-void
.end method

.method public setaName(Ljava/lang/String;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aName:Ljava/lang/String;

    return-void
.end method

.method public setgIcon(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gIcon:Ljava/lang/String;

    return-void
.end method

.method public setgId(I)V
    .locals 0

    .line 70
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gId:I

    return-void
.end method

.method public setgMemberCount(I)V
    .locals 0

    .line 94
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gMemberCount:I

    return-void
.end method

.method public setgName(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gName:Ljava/lang/String;

    return-void
.end method

.method public setuIcon(Ljava/lang/String;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uIcon:Ljava/lang/String;

    return-void
.end method

.method public setuId(I)V
    .locals 0

    .line 126
    iput p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uId:I

    return-void
.end method

.method public setuName(Ljava/lang/String;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uName:Ljava/lang/String;

    return-void
.end method

.method public setuNikeName(Ljava/lang/String;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uNikeName:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 186
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    const/16 v1, 0xe

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gId:I

    .line 195
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gIcon:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->gMemberCount:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    iget v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aId:I

    .line 196
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->aIcon:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    iget v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uId:I

    .line 197
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x7

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uNikeName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x9

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->uIcon:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->reason:Ljava/lang/String;

    .line 198
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->CSNN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xb

    aput-object v2, v1, v3

    iget v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->state:I

    .line 199
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xc

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/yanhua/femv2/rongcloud/module/GroupMemberManageEventInfo;->eventType:Ljava/lang/String;

    const/16 v3, 0xd

    aput-object v2, v1, v3

    const-string v2, "=====group info=====\nid:%d,\tname:%s,\ticon:%s,\tmember count:%d\n=====Administrator=====\nid:%d,\tname:%s,\ticon:%s\n=====User=====\nid:%d,\tname:%s,\tnike name:%s,\ticon:%s\nreason=%s\n=====Other=====\nstate=%d,\ttype=%d\r\n"

    .line 186
    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
