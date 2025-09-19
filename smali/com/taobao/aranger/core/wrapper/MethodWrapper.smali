.class public Lcom/taobao/aranger/core/wrapper/MethodWrapper;
.super Lcom/taobao/aranger/core/wrapper/BaseWrapper;
.source "MethodWrapper.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/taobao/aranger/core/wrapper/MethodWrapper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mParameterTypes:[Ljava/lang/String;

.field private mReturnType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Lcom/taobao/aranger/core/wrapper/MethodWrapper$1;

    invoke-direct {v0}, Lcom/taobao/aranger/core/wrapper/MethodWrapper$1;-><init>()V

    sput-object v0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/taobao/aranger/core/wrapper/BaseWrapper;-><init>()V

    return-void
.end method

.method public static obtain()Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 1

    .line 15
    new-instance v0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    invoke-direct {v0}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;-><init>()V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getParameterTypes()[Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mParameterTypes:[Ljava/lang/String;

    return-object v0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mReturnType:Ljava/lang/String;

    return-object v0
.end method

.method readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 68
    invoke-super {p0, p1}, Lcom/taobao/aranger/core/wrapper/BaseWrapper;->readFromParcel(Landroid/os/Parcel;)V

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mParameterTypes:[Ljava/lang/String;

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mReturnType:Ljava/lang/String;

    return-void
.end method

.method public setMethodName(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 0

    .line 84
    invoke-virtual {p0, p1}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->setName(Ljava/lang/String;)V

    return-object p0
.end method

.method public setParameterTypes([Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mParameterTypes:[Ljava/lang/String;

    return-object p0
.end method

.method public setReturnType(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mReturnType:Ljava/lang/String;

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 62
    invoke-super {p0, p1, p2}, Lcom/taobao/aranger/core/wrapper/BaseWrapper;->writeToParcel(Landroid/os/Parcel;I)V

    .line 63
    iget-object p2, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mParameterTypes:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 64
    iget-object p2, p0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->mReturnType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
