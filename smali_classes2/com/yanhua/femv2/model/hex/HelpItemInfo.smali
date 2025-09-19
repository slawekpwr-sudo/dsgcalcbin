.class public Lcom/yanhua/femv2/model/hex/HelpItemInfo;
.super Ljava/lang/Object;
.source "HelpItemInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private TAG:Ljava/lang/String;

.field bitmap:Landroid/graphics/Bitmap;

.field text:Ljava/lang/String;

.field type:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Lcom/yanhua/femv2/model/hex/HelpItemInfo$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/hex/HelpItemInfo$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ILandroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "HelpItemInfo"

    .line 10
    iput-object v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->TAG:Ljava/lang/String;

    .line 16
    iput p1, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->type:I

    .line 17
    iput-object p2, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->bitmap:Landroid/graphics/Bitmap;

    .line 18
    iput-object p3, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->text:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "HelpItemInfo"

    .line 10
    iput-object v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->TAG:Ljava/lang/String;

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->type:I

    .line 47
    const-class v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->bitmap:Landroid/graphics/Bitmap;

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->text:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->type:I

    return v0
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->bitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->text:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->type:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 71
    :try_start_0
    iget v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->type:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 73
    iget-object p2, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->text:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 75
    iget-object p2, p0, Lcom/yanhua/femv2/model/hex/HelpItemInfo;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "e:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
