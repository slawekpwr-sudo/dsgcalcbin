.class public Lio/rong/imlib/model/CSGroupItem;
.super Ljava/lang/Object;
.source "CSGroupItem.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/imlib/model/CSGroupItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private id:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private online:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 81
    new-instance v0, Lio/rong/imlib/model/CSGroupItem$1;

    invoke-direct {v0}, Lio/rong/imlib/model/CSGroupItem$1;-><init>()V

    sput-object v0, Lio/rong/imlib/model/CSGroupItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lio/rong/imlib/model/CSGroupItem;->id:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lio/rong/imlib/model/CSGroupItem;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lio/rong/imlib/model/CSGroupItem;->online:Z

    .line 28
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/rong/imlib/model/CSGroupItem;->id:Ljava/lang/String;

    .line 29
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/rong/imlib/model/CSGroupItem;->name:Ljava/lang/String;

    .line 30
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lio/rong/imlib/model/CSGroupItem;->online:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lio/rong/imlib/model/CSGroupItem;->id:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lio/rong/imlib/model/CSGroupItem;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lio/rong/imlib/model/CSGroupItem;->online:Z

    .line 22
    iput-object p1, p0, Lio/rong/imlib/model/CSGroupItem;->id:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lio/rong/imlib/model/CSGroupItem;->name:Ljava/lang/String;

    .line 24
    iput-boolean p3, p0, Lio/rong/imlib/model/CSGroupItem;->online:Z

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lio/rong/imlib/model/CSGroupItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lio/rong/imlib/model/CSGroupItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOnline()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lio/rong/imlib/model/CSGroupItem;->online:Z

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 76
    iget-object p2, p0, Lio/rong/imlib/model/CSGroupItem;->id:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 77
    iget-object p2, p0, Lio/rong/imlib/model/CSGroupItem;->name:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 78
    iget-boolean p2, p0, Lio/rong/imlib/model/CSGroupItem;->online:Z

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    return-void
.end method
