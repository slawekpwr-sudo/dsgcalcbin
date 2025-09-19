.class public Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
.super Lcom/taobao/aranger/core/wrapper/BaseWrapper;
.source "ObjectWrapper.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/taobao/aranger/core/wrapper/ObjectWrapper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mTimeStamp:Ljava/lang/String;

.field private mType:I

.field private objectClass:Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper$1;

    invoke-direct {v0}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper$1;-><init>()V

    sput-object v0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/taobao/aranger/core/wrapper/BaseWrapper;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/aranger/core/wrapper/ObjectWrapper$1;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;-><init>()V

    return-void
.end method

.method public static obtain()Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
    .locals 1

    .line 44
    new-instance v0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    invoke-direct {v0}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;-><init>()V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getObjectClass()Ljava/lang/Class;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->objectClass:Ljava/lang/Class;

    return-object v0
.end method

.method public getTimeStamp()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mTimeStamp:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 88
    iget v0, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mType:I

    return v0
.end method

.method readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 63
    invoke-super {p0, p1}, Lcom/taobao/aranger/core/wrapper/BaseWrapper;->readFromParcel(Landroid/os/Parcel;)V

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mTimeStamp:Ljava/lang/String;

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mType:I

    return-void
.end method

.method public setObjectClass(Ljava/lang/Class;)Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/taobao/aranger/core/wrapper/ObjectWrapper;"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->objectClass:Ljava/lang/Class;

    .line 79
    const-class v0, Lcom/taobao/aranger/annotation/type/ServiceName;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/taobao/aranger/annotation/type/ServiceName;

    invoke-interface {p1}, Lcom/taobao/aranger/annotation/type/ServiceName;->value()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->setName(Ljava/lang/String;)V

    return-object p0
.end method

.method public setTimeStamp(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mTimeStamp:Ljava/lang/String;

    return-object p0
.end method

.method public setType(I)Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
    .locals 0

    .line 73
    iput p1, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mType:I

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 57
    invoke-super {p0, p1, p2}, Lcom/taobao/aranger/core/wrapper/BaseWrapper;->writeToParcel(Landroid/os/Parcel;I)V

    .line 58
    iget-object p2, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mTimeStamp:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    iget p2, p0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->mType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
