.class public Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;
.super Ljava/lang/Object;
.source "DeviceAuthInfo.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/io/Serializable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOWNLOADED:I = 0x1

.field public static final UNLOADED:I = 0x0

.field private static final serialVersionUID:J = 0x75bcd15L


# instance fields
.field private mAuthTime:Ljava/lang/String;

.field private mDownloadedStatus:I

.field private mFuncId:Ljava/lang/String;

.field private mFuncName:Ljava/lang/String;

.field private mFuncNameEn:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 68
    new-instance v0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncId:Ljava/lang/String;

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncName:Ljava/lang/String;

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mAuthTime:Ljava/lang/String;

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncNameEn:Ljava/lang/String;

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mDownloadedStatus:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/yanhua/femv2/device/mode/DeviceAuthInfo$1;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncId:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncName:Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mAuthTime:Ljava/lang/String;

    .line 30
    iput-object p4, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncNameEn:Ljava/lang/String;

    .line 31
    iput p5, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mDownloadedStatus:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAuthTime()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mAuthTime:Ljava/lang/String;

    return-object v0
.end method

.method public getFuncId()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncId:Ljava/lang/String;

    return-object v0
.end method

.method public getFuncName()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncName:Ljava/lang/String;

    return-object v0
.end method

.method public getFuncNameEn()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncNameEn:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mDownloadedStatus:I

    return v0
.end method

.method public getStatusForStr(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 88
    iget v0, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mDownloadedStatus:I

    if-nez v0, :cond_0

    const v0, 0x7f10012e

    .line 89
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const v0, 0x7f10012d

    .line 90
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public setStatus(I)V
    .locals 0

    .line 52
    iput p1, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mDownloadedStatus:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeviceAuthInfo{mFuncId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mFuncName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mAuthTime=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mAuthTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mFuncNameEn=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncNameEn:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", mDownloadedStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mDownloadedStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 62
    iget-object p2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 63
    iget-object p2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 64
    iget-object p2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mAuthTime:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 65
    iget-object p2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mFuncNameEn:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 66
    iget p2, p0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->mDownloadedStatus:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
