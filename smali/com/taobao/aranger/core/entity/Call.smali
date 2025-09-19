.class public Lcom/taobao/aranger/core/entity/Call;
.super Ljava/lang/Object;
.source "Call.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/taobao/aranger/core/entity/Call;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private isOneWay:Z

.field private mDataSize:J

.field private mMethodWrapper:Lcom/taobao/aranger/core/wrapper/MethodWrapper;

.field private mObjectWrapper:Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

.field private mParameterWrappers:[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

.field private mRemoteProviderUri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Lcom/taobao/aranger/core/entity/Call$1;

    invoke-direct {v0}, Lcom/taobao/aranger/core/entity/Call$1;-><init>()V

    sput-object v0, Lcom/taobao/aranger/core/entity/Call;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/taobao/aranger/core/entity/Call;Landroid/os/Parcel;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcom/taobao/aranger/core/entity/Call;->readFromParcel(Landroid/os/Parcel;)V

    return-void
.end method

.method public static obtain()Lcom/taobao/aranger/core/entity/Call;
    .locals 1

    .line 20
    new-instance v0, Lcom/taobao/aranger/core/entity/Call;

    invoke-direct {v0}, Lcom/taobao/aranger/core/entity/Call;-><init>()V

    return-object v0
.end method

.method private readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 81
    sget-object v0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    iput-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mObjectWrapper:Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    .line 82
    sget-object v0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    iput-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mMethodWrapper:Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    .line 83
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/taobao/aranger/utils/SerializeUtils;->readFromParcel(Ljava/lang/ClassLoader;Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    check-cast p1, [Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    iput-object p1, p0, Lcom/taobao/aranger/core/entity/Call;->mParameterWrappers:[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDataSize()J
    .locals 2

    .line 103
    iget-wide v0, p0, Lcom/taobao/aranger/core/entity/Call;->mDataSize:J

    return-wide v0
.end method

.method public getMethodWrapper()Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mMethodWrapper:Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    return-object v0
.end method

.method public getObjectWrapper()Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mObjectWrapper:Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    return-object v0
.end method

.method public getParameterWrappers()[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mParameterWrappers:[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    return-object v0
.end method

.method public getRemoteProviderUri()Landroid/net/Uri;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mRemoteProviderUri:Landroid/net/Uri;

    return-object v0
.end method

.method public isOneWay()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lcom/taobao/aranger/core/entity/Call;->isOneWay:Z

    return v0
.end method

.method public setMethodWrapper(Lcom/taobao/aranger/core/wrapper/MethodWrapper;)Lcom/taobao/aranger/core/entity/Call;
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/taobao/aranger/core/entity/Call;->mMethodWrapper:Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    return-object p0
.end method

.method public setObjectWrapper(Lcom/taobao/aranger/core/wrapper/ObjectWrapper;)Lcom/taobao/aranger/core/entity/Call;
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/taobao/aranger/core/entity/Call;->mObjectWrapper:Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    return-object p0
.end method

.method public setOneWay(Z)Lcom/taobao/aranger/core/entity/Call;
    .locals 0

    .line 126
    iput-boolean p1, p0, Lcom/taobao/aranger/core/entity/Call;->isOneWay:Z

    return-object p0
.end method

.method public setParameterWrappers([Lcom/taobao/aranger/core/wrapper/ParameterWrapper;)Lcom/taobao/aranger/core/entity/Call;
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/taobao/aranger/core/entity/Call;->mParameterWrappers:[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    return-object p0
.end method

.method public setRemoteProviderUri(Landroid/net/Uri;)Lcom/taobao/aranger/core/entity/Call;
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/taobao/aranger/core/entity/Call;->mRemoteProviderUri:Landroid/net/Uri;

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mObjectWrapper:Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->writeToParcel(Landroid/os/Parcel;I)V

    .line 76
    iget-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mMethodWrapper:Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    invoke-virtual {v0, p1, p2}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->writeToParcel(Landroid/os/Parcel;I)V

    .line 77
    iget-object v0, p0, Lcom/taobao/aranger/core/entity/Call;->mParameterWrappers:[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    const/4 v1, 0x1

    invoke-static {p1, v0, p2, v1}, Lcom/taobao/aranger/utils/SerializeUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Object;IZ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/taobao/aranger/core/entity/Call;->mDataSize:J

    return-void
.end method
