.class public Lcom/yanhua/femv2/model/tech/TechInfo$Service;
.super Ljava/lang/Object;
.source "TechInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/model/tech/TechInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Service"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field id:I

.field name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 236
    new-instance v0, Lcom/yanhua/femv2/model/tech/TechInfo$Service$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/tech/TechInfo$Service$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    iput p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->id:I

    .line 228
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->name:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 231
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 232
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->id:I

    .line 233
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->name:Ljava/lang/String;

    return-void
.end method

.method public static obtain(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo$Service;
    .locals 3

    .line 250
    :try_start_0
    new-instance v0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    const-string v1, "id"

    invoke-static {p0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    const-string v2, "name"

    .line 251
    invoke-static {p0, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;-><init>(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 253
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getId()I
    .locals 1

    .line 259
    iget v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->id:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setId(I)V
    .locals 0

    .line 263
    iput p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->id:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->name:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 281
    iget p2, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->id:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 282
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
