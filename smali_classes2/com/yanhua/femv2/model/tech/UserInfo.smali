.class public Lcom/yanhua/femv2/model/tech/UserInfo;
.super Lcom/yanhua/femv2/model/tech/SimpleObject;
.source "UserInfo.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/model/tech/UserInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected account:Ljava/lang/String;

.field private capWords:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 87
    new-instance v0, Lcom/yanhua/femv2/model/tech/UserInfo$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/tech/UserInfo$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/UserInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 52
    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 57
    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    .line 58
    iput-object p5, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->capWords:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 75
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(Landroid/os/Parcel;)V

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->capWords:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(Landroid/os/Parcel;)V

    .line 66
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/model/tech/SimpleObject;-><init>(Landroid/os/Parcel;)V

    .line 70
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    .line 71
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->capWords:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    return-object v0
.end method

.method public getCapWords()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->capWords:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUserId()I
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/yanhua/femv2/model/tech/UserInfo;->getId()I

    move-result v0

    return v0
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    return-void
.end method

.method public setCapWords(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->capWords:Ljava/lang/String;

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setUserId(I)V
    .locals 0

    .line 37
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/model/tech/UserInfo;->setId(I)V

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 82
    invoke-super {p0, p1, p2}, Lcom/yanhua/femv2/model/tech/SimpleObject;->writeToParcel(Landroid/os/Parcel;I)V

    .line 83
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->account:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/UserInfo;->capWords:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
