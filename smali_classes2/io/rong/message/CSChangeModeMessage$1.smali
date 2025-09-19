.class final Lio/rong/message/CSChangeModeMessage$1;
.super Ljava/lang/Object;
.source "CSChangeModeMessage.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/message/CSChangeModeMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lio/rong/message/CSChangeModeMessage;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lio/rong/message/CSChangeModeMessage;
    .locals 1

    .line 121
    new-instance v0, Lio/rong/message/CSChangeModeMessage;

    invoke-direct {v0, p1}, Lio/rong/message/CSChangeModeMessage;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 117
    invoke-virtual {p0, p1}, Lio/rong/message/CSChangeModeMessage$1;->createFromParcel(Landroid/os/Parcel;)Lio/rong/message/CSChangeModeMessage;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lio/rong/message/CSChangeModeMessage;
    .locals 0

    .line 126
    new-array p1, p1, [Lio/rong/message/CSChangeModeMessage;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 117
    invoke-virtual {p0, p1}, Lio/rong/message/CSChangeModeMessage$1;->newArray(I)[Lio/rong/message/CSChangeModeMessage;

    move-result-object p1

    return-object p1
.end method
