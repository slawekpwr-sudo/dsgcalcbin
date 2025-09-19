.class final Lcom/taobao/aranger/core/wrapper/ObjectWrapper$1;
.super Ljava/lang/Object;
.source "ObjectWrapper.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/taobao/aranger/core/wrapper/ObjectWrapper;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
    .locals 2

    .line 33
    new-instance v0, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;-><init>(Lcom/taobao/aranger/core/wrapper/ObjectWrapper$1;)V

    .line 34
    invoke-virtual {v0, p1}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->readFromParcel(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper$1;->createFromParcel(Landroid/os/Parcel;)Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/taobao/aranger/core/wrapper/ObjectWrapper;
    .locals 0

    .line 39
    new-array p1, p1, [Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper$1;->newArray(I)[Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    move-result-object p1

    return-object p1
.end method
