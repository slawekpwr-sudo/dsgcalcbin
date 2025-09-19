.class final Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem$1;
.super Ljava/lang/Object;
.source "PictureSelectorActivity.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 730
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;
    .locals 1

    .line 734
    new-instance v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    invoke-direct {v0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 730
    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem$1;->createFromParcel(Landroid/os/Parcel;)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;
    .locals 0

    .line 739
    new-array p1, p1, [Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 730
    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem$1;->newArray(I)[Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    move-result-object p1

    return-object p1
.end method
