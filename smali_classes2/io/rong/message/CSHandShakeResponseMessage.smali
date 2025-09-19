.class public Lio/rong/message/CSHandShakeResponseMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "CSHandShakeResponseMessage.java"


# annotations
.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x0
    value = "RC:CsHsR"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/message/CSHandShakeResponseMessage;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CSHandShakeResponseMessage"


# instance fields
.field private adminTipTime:I

.field private adminTipWord:Ljava/lang/String;

.field private announceClickFlag:I

.field private announceClickUrl:Ljava/lang/String;

.field private announceMsg:Ljava/lang/String;

.field private announceMsgFlag:I

.field private companyIcon:Ljava/lang/String;

.field private companyName:Ljava/lang/String;

.field private disableLocation:Z

.field private evaEntryPoint:I

.field private evaType:I

.field private groupList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/CSGroupItem;",
            ">;"
        }
    .end annotation
.end field

.field private humanEvaluateList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/message/CSHumanEvaluateItem;",
            ">;"
        }
    .end annotation
.end field

.field private isBlack:Z

.field private isSuspendWhenQuit:I

.field private leaveMessageConfigType:I

.field private leaveMessageNativeInfo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/CSLMessageItem;",
            ">;"
        }
    .end annotation
.end field

.field private leaveMessageWebUrl:Landroid/net/Uri;

.field private mode:I

.field private msg:Ljava/lang/String;

.field private pid:Ljava/lang/String;

.field private reportResolveStatus:Z

.field private requiredChangMode:Z

.field private robotHelloWord:Ljava/lang/String;

.field private robotLogo:Ljava/lang/String;

.field private robotName:Ljava/lang/String;

.field private robotSessionNoEva:Ljava/lang/String;

.field private sid:Ljava/lang/String;

.field private status:I

.field private uid:Ljava/lang/String;

.field private userTipTime:I

.field private userTipWord:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 615
    new-instance v0, Lio/rong/message/CSHandShakeResponseMessage$1;

    invoke-direct {v0}, Lio/rong/message/CSHandShakeResponseMessage$1;-><init>()V

    sput-object v0, Lio/rong/message/CSHandShakeResponseMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 102
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 578
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    .line 579
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->status:I

    .line 580
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->msg:Ljava/lang/String;

    .line 581
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->uid:Ljava/lang/String;

    .line 582
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->sid:Ljava/lang/String;

    .line 583
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->pid:Ljava/lang/String;

    .line 584
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyName:Ljava/lang/String;

    .line 585
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyIcon:Ljava/lang/String;

    .line 586
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->isBlack:Z

    .line 587
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->requiredChangMode:Z

    .line 588
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->mode:I

    .line 589
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotName:Ljava/lang/String;

    .line 590
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotLogo:Ljava/lang/String;

    .line 591
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotHelloWord:Ljava/lang/String;

    .line 592
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotSessionNoEva:Ljava/lang/String;

    .line 593
    sget-object v0, Lio/rong/message/CSHumanEvaluateItem;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    .line 594
    sget-object v0, Lio/rong/imlib/model/CSGroupItem;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    .line 596
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipTime:I

    .line 597
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipWord:Ljava/lang/String;

    .line 598
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipTime:I

    .line 599
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipWord:Ljava/lang/String;

    .line 601
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaEntryPoint:I

    .line 602
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaType:I

    .line 603
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->disableLocation:Z

    .line 604
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    iput-boolean v1, p0, Lio/rong/message/CSHandShakeResponseMessage;->reportResolveStatus:Z

    .line 605
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageConfigType:I

    .line 606
    const-class v0, Landroid/net/Uri;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageWebUrl:Landroid/net/Uri;

    .line 607
    sget-object v0, Lio/rong/imlib/model/CSLMessageItem;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    .line 608
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->isSuspendWhenQuit:I

    .line 609
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsgFlag:I

    .line 610
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsg:Ljava/lang/String;

    .line 611
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickFlag:I

    .line 612
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickUrl:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 12

    const-string v0, "type"

    const-string v1, "suspendWhenQuit"

    const-string v2, "adminTipTime"

    const-string v3, "userTipTime"

    const-string v4, ""

    .line 107
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    .line 48
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    .line 49
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    .line 99
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    .line 110
    :try_start_0
    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v5, p1, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 112
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const/4 v5, 0x0

    .line 116
    :goto_0
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "data"

    .line 117
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "status"

    .line 118
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    iput v6, p0, Lio/rong/message/CSHandShakeResponseMessage;->status:I

    const-string v6, "msg"

    .line 119
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->msg:Ljava/lang/String;

    .line 121
    iget p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->status:I

    if-eqz p1, :cond_10

    const-string p1, "uid"

    .line 122
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->uid:Ljava/lang/String;

    const-string p1, "sid"

    .line 123
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->sid:Ljava/lang/String;

    const-string p1, "pid"

    .line 124
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->pid:Ljava/lang/String;

    const-string p1, "serviceType"

    .line 125
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 126
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 127
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->mode:I

    :cond_0
    const-string p1, "isblack"

    .line 128
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 129
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v6, :cond_2

    .line 130
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v7, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->isBlack:Z

    :cond_2
    const-string p1, "notAutoCha"

    .line 131
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 132
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 133
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v7, :cond_3

    const/4 p1, 0x1

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    iput-boolean p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->requiredChangMode:Z

    .line 135
    :cond_4
    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 136
    iput v8, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipTime:I

    goto :goto_3

    .line 138
    :cond_5
    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipTime:I

    :goto_3
    const-string p1, "userTipWord"

    .line 140
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipWord:Ljava/lang/String;

    .line 141
    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 142
    iput v8, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipTime:I

    goto :goto_4

    .line 144
    :cond_6
    invoke-virtual {v5, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipTime:I

    :goto_4
    const-string p1, "adminTipWord"

    .line 146
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipWord:Ljava/lang/String;

    const-string p1, "announceMsgFlag"

    .line 148
    invoke-virtual {v5, p1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 149
    iput p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsgFlag:I

    const-string p1, "announceMsg"

    .line 150
    invoke-virtual {v5, p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 151
    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsg:Ljava/lang/String;

    const-string p1, "announceClickFlag"

    .line 152
    invoke-virtual {v5, p1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    .line 153
    iput p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickFlag:I

    const-string p1, "announceClickUrl"

    .line 154
    invoke-virtual {v5, p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 155
    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickUrl:Ljava/lang/String;

    const-string p1, "robotName"

    .line 157
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotName:Ljava/lang/String;

    const-string p1, "robotIcon"

    .line 158
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotLogo:Ljava/lang/String;

    const-string p1, "robotWelcome"

    .line 159
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotHelloWord:Ljava/lang/String;

    const-string p1, "companyIcon"

    .line 160
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyIcon:Ljava/lang/String;

    const-string p1, "companyName"

    .line 161
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyName:Ljava/lang/String;

    const-string p1, "robotSessionNoEva"

    .line 162
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotSessionNoEva:Ljava/lang/String;

    const-string p1, "evaluateList"

    .line 163
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 164
    iget-object v2, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    if-eqz p1, :cond_8

    .line 165
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_8

    const/4 v2, 0x0

    .line 166
    :goto_5
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_8

    .line 167
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "value"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 168
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "description"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 170
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    const/4 v3, 0x0

    goto :goto_6

    .line 173
    :cond_7
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 174
    :goto_6
    iget-object v6, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    new-instance v9, Lio/rong/message/CSHumanEvaluateItem;

    invoke-direct {v9, v3, v4}, Lio/rong/message/CSHumanEvaluateItem;-><init>(ILjava/lang/String;)V

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    const-string p1, "groups"

    .line 178
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 179
    iget-object v2, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    const-string v2, "name"

    if-eqz p1, :cond_9

    .line 180
    :try_start_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_9

    const/4 v3, 0x0

    .line 181
    :goto_7
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 182
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "id"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 183
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 184
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "online"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    .line 185
    iget-object v10, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    new-instance v11, Lio/rong/imlib/model/CSGroupItem;

    invoke-direct {v11, v4, v6, v9}, Lio/rong/imlib/model/CSGroupItem;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 189
    :cond_9
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, -0x1

    .line 190
    iput p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->isSuspendWhenQuit:I

    goto :goto_8

    .line 192
    :cond_a
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->isSuspendWhenQuit:I

    :goto_8
    const-string p1, "disableLocation"

    .line 195
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v7, :cond_b

    const/4 p1, 0x1

    goto :goto_9

    :cond_b
    const/4 p1, 0x0

    :goto_9
    iput-boolean p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->disableLocation:Z

    const-string p1, "evaConf"

    .line 197
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_d

    const-string v1, "evaEntryPoint"

    .line 199
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaEntryPoint:I

    const-string v1, "evaType"

    .line 200
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaType:I

    const-string v1, "reportResolveStatus"

    .line 201
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, v7, :cond_c

    const/4 p1, 0x1

    goto :goto_a

    :cond_c
    const/4 p1, 0x0

    :goto_a
    iput-boolean p1, p0, Lio/rong/message/CSHandShakeResponseMessage;->reportResolveStatus:Z

    :cond_d
    const-string p1, "leaveMsgConf"

    .line 204
    invoke-virtual {v5, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_10

    .line 206
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageConfigType:I

    const-string v1, "customConf"

    .line 207
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_e

    const-string v3, "url"

    .line 209
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 210
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 211
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageWebUrl:Landroid/net/Uri;

    :cond_e
    const-string v1, "defaultConf"

    .line 215
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 216
    iget-object v1, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    if-eqz p1, :cond_10

    .line 217
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_10

    const/4 v1, 0x0

    .line 218
    :goto_b
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_10

    .line 219
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 220
    new-instance v4, Lio/rong/imlib/model/CSLMessageItem;

    invoke-direct {v4}, Lio/rong/imlib/model/CSLMessageItem;-><init>()V

    .line 221
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setName(Ljava/lang/String;)V

    const-string v5, "title"

    .line 222
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setTitle(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setType(Ljava/lang/String;)V

    const-string v5, "defaultText"

    .line 224
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setDefaultText(Ljava/lang/String;)V

    const-string v5, "required"

    .line 225
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setRequired(Z)V

    const-string v5, "max"

    .line 226
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setMax(I)V

    const-string v5, "verification"

    .line 227
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setVerification(Ljava/lang/String;)V

    const-string v5, "message"

    .line 229
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_f

    .line 231
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const-string v6, "empty"

    .line 232
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "wrong_format"

    .line 233
    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "over_length"

    const/4 v9, 0x2

    .line 234
    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    invoke-virtual {v4, v5}, Lio/rong/imlib/model/CSLMessageItem;->setMessage(Ljava/util/Map;)V

    .line 237
    :cond_f
    iget-object v3, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :catch_1
    move-exception p1

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JSONException "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CSHandShakeResponseMessage"

    invoke-static {v0, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    return-void
.end method

.method public static obtain()Lio/rong/message/CSHandShakeResponseMessage;
    .locals 1

    .line 254
    new-instance v0, Lio/rong/message/CSHandShakeResponseMessage;

    invoke-direct {v0}, Lio/rong/message/CSHandShakeResponseMessage;-><init>()V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAdminTipTime()I
    .locals 1

    .line 439
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipTime:I

    return v0
.end method

.method public getAdminTipWord()Ljava/lang/String;
    .locals 1

    .line 448
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipWord:Ljava/lang/String;

    return-object v0
.end method

.method public getAnnounceClickFlag()I
    .locals 1

    .line 513
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickFlag:I

    return v0
.end method

.method public getAnnounceClickUrl()Ljava/lang/String;
    .locals 1

    .line 517
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getAnnounceMsg()Ljava/lang/String;
    .locals 1

    .line 509
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsg:Ljava/lang/String;

    return-object v0
.end method

.method public getAnnounceMsgFlag()I
    .locals 1

    .line 505
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsgFlag:I

    return v0
.end method

.method public getCode()I
    .locals 1

    .line 310
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->status:I

    return v0
.end method

.method public getCompanyIcon()Ljava/lang/String;
    .locals 1

    .line 383
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyIcon:Ljava/lang/String;

    return-object v0
.end method

.method public getCompanyName()Ljava/lang/String;
    .locals 1

    .line 374
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyName:Ljava/lang/String;

    return-object v0
.end method

.method public getEntryPoint()I
    .locals 1

    .line 464
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaEntryPoint:I

    return v0
.end method

.method public getEvaType()I
    .locals 1

    .line 472
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaType:I

    return v0
.end method

.method public getGroupList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/CSGroupItem;",
            ">;"
        }
    .end annotation

    .line 412
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getHumanEvaluateList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lio/rong/message/CSHumanEvaluateItem;",
            ">;"
        }
    .end annotation

    .line 402
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getLeaveMessageConfigType()I
    .locals 1

    .line 487
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageConfigType:I

    return v0
.end method

.method public getLeaveMessageNativeInfo()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/model/CSLMessageItem;",
            ">;"
        }
    .end annotation

    .line 501
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getLeaveMessageWebUrl()Landroid/net/Uri;
    .locals 1

    .line 494
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageWebUrl:Landroid/net/Uri;

    return-object v0
.end method

.method public getMode()Lio/rong/imlib/model/CustomServiceMode;
    .locals 1

    .line 338
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->mode:I

    invoke-static {v0}, Lio/rong/imlib/model/CustomServiceMode;->valueOf(I)Lio/rong/imlib/model/CustomServiceMode;

    move-result-object v0

    return-object v0
.end method

.method public getMsg()Ljava/lang/String;
    .locals 1

    .line 319
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public getPid()Ljava/lang/String;
    .locals 1

    .line 301
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->pid:Ljava/lang/String;

    return-object v0
.end method

.method public getRobotHelloWord()Ljava/lang/String;
    .locals 1

    .line 365
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotHelloWord:Ljava/lang/String;

    return-object v0
.end method

.method public getRobotLogo()Ljava/lang/String;
    .locals 1

    .line 356
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotLogo:Ljava/lang/String;

    return-object v0
.end method

.method public getRobotName()Ljava/lang/String;
    .locals 1

    .line 347
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotName:Ljava/lang/String;

    return-object v0
.end method

.method public getRobotSessionNoEva()Ljava/lang/String;
    .locals 1

    .line 392
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotSessionNoEva:Ljava/lang/String;

    return-object v0
.end method

.method public getSid()Ljava/lang/String;
    .locals 1

    .line 287
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->sid:Ljava/lang/String;

    return-object v0
.end method

.method public getUid()Ljava/lang/String;
    .locals 1

    .line 272
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->uid:Ljava/lang/String;

    return-object v0
.end method

.method public getUserTipTime()I
    .locals 1

    .line 421
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipTime:I

    return v0
.end method

.method public getUserTipWord()Ljava/lang/String;
    .locals 1

    .line 430
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipWord:Ljava/lang/String;

    return-object v0
.end method

.method public isBlack()Z
    .locals 1

    .line 328
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->isBlack:Z

    return v0
.end method

.method public isDisableLocation()Z
    .locals 1

    .line 521
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->disableLocation:Z

    return v0
.end method

.method public isReportResolveStatus()Z
    .locals 1

    .line 479
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->reportResolveStatus:Z

    return v0
.end method

.method public isRequiredChangMode()Z
    .locals 1

    .line 258
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->requiredChangMode:Z

    return v0
.end method

.method public isSuspendWhenQuit()I
    .locals 1

    .line 456
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->isSuspendWhenQuit:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 542
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->status:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 543
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->msg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 544
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->uid:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 545
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->sid:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 546
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->pid:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 547
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 548
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->companyIcon:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 549
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->isBlack:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 550
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->requiredChangMode:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 551
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->mode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 552
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 553
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotLogo:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 554
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotHelloWord:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 555
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->robotSessionNoEva:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 556
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->humanEvaluateList:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 557
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->groupList:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 559
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipTime:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 560
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->userTipWord:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 561
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipTime:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 562
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->adminTipWord:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 564
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaEntryPoint:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 565
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->evaType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 566
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->disableLocation:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 567
    iget-boolean v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->reportResolveStatus:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 568
    iget v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageConfigType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 569
    iget-object v0, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageWebUrl:Landroid/net/Uri;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 570
    iget-object p2, p0, Lio/rong/message/CSHandShakeResponseMessage;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 571
    iget p2, p0, Lio/rong/message/CSHandShakeResponseMessage;->isSuspendWhenQuit:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 572
    iget p2, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsgFlag:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 573
    iget-object p2, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceMsg:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 574
    iget p2, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickFlag:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 575
    iget-object p2, p0, Lio/rong/message/CSHandShakeResponseMessage;->announceClickUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
