.class Lcom/yanhua/femv2/model/tech/TechInfo$Brand$1;
.super Ljava/lang/Object;
.source "TechInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/model/tech/TechInfo$Brand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/yanhua/femv2/model/tech/TechInfo$Brand;
    .locals 1

    .line 164
    new-instance v0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 161
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand$1;->createFromParcel(Landroid/os/Parcel;)Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/yanhua/femv2/model/tech/TechInfo$Brand;
    .locals 0

    .line 169
    new-array p1, p1, [Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 161
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand$1;->newArray(I)[Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    move-result-object p1

    return-object p1
.end method
