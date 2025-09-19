.class public Lcom/yanhua/femv2/model/tech/TechInfo$Brand;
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
    name = "Brand"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field id:I

.field logo:Ljava/lang/String;

.field name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 161
    new-instance v0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    iput p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->id:I

    .line 151
    iput-object p2, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->name:Ljava/lang/String;

    .line 152
    iput-object p3, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->logo:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->id:I

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->name:Ljava/lang/String;

    .line 158
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->logo:Ljava/lang/String;

    return-void
.end method

.method public static obtain(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo$Brand;
    .locals 4

    :try_start_0
    const-string v0, "icon"

    .line 175
    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "logo"

    .line 177
    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 178
    :cond_0
    new-instance v1, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    const-string v2, "id"

    invoke-static {p0, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    const-string v3, "name"

    .line 179
    invoke-static {p0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0, v0}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;-><init>(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    .line 181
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

    .line 186
    iget v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->id:I

    return v0
.end method

.method public getLogo()Ljava/lang/String;
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->logo:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setId(I)V
    .locals 0

    .line 190
    iput p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->id:I

    return-void
.end method

.method public setLogo(Ljava/lang/String;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->logo:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->name:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 216
    iget p2, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->id:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 218
    iget-object p2, p0, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->logo:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
