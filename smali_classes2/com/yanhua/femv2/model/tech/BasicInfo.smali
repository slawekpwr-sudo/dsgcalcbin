.class public Lcom/yanhua/femv2/model/tech/BasicInfo;
.super Ljava/lang/Object;
.source "BasicInfo.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/model/tech/BasicInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected avatar:Ljava/lang/String;

.field protected nickName:Ljava/lang/String;

.field protected userId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Lcom/yanhua/femv2/model/tech/BasicInfo$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/tech/BasicInfo$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/BasicInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput p1, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->userId:I

    .line 21
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->nickName:Ljava/lang/String;

    .line 22
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->avatar:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->userId:I

    .line 27
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->nickName:Ljava/lang/String;

    .line 28
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->avatar:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAvatar()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->avatar:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->userId:I

    return v0
.end method

.method public setAvatar(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->avatar:Ljava/lang/String;

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->nickName:Ljava/lang/String;

    return-void
.end method

.method public setUserId(I)V
    .locals 0

    .line 48
    iput p1, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->userId:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 75
    iget p2, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->userId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 76
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->nickName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 77
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/BasicInfo;->avatar:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
