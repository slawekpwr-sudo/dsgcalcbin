.class final Lio/rong/message/CSHandShakeResponseMessage$1;
.super Ljava/lang/Object;
.source "CSHandShakeResponseMessage.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/message/CSHandShakeResponseMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lio/rong/message/CSHandShakeResponseMessage;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 615
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lio/rong/message/CSHandShakeResponseMessage;
    .locals 1

    .line 618
    new-instance v0, Lio/rong/message/CSHandShakeResponseMessage;

    invoke-direct {v0, p1}, Lio/rong/message/CSHandShakeResponseMessage;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 615
    invoke-virtual {p0, p1}, Lio/rong/message/CSHandShakeResponseMessage$1;->createFromParcel(Landroid/os/Parcel;)Lio/rong/message/CSHandShakeResponseMessage;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lio/rong/message/CSHandShakeResponseMessage;
    .locals 0

    .line 623
    new-array p1, p1, [Lio/rong/message/CSHandShakeResponseMessage;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 615
    invoke-virtual {p0, p1}, Lio/rong/message/CSHandShakeResponseMessage$1;->newArray(I)[Lio/rong/message/CSHandShakeResponseMessage;

    move-result-object p1

    return-object p1
.end method
