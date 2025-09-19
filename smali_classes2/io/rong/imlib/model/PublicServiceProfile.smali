.class public Lio/rong/imlib/model/PublicServiceProfile;
.super Ljava/lang/Object;
.source "PublicServiceProfile.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/imlib/model/PublicServiceProfile;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private introduction:Ljava/lang/String;

.field private isFollowed:Z

.field private isGlobal:Z

.field private menu:Lio/rong/imlib/model/PublicServiceMenu;

.field private name:Ljava/lang/String;

.field private portraitUri:Landroid/net/Uri;

.field private publicServiceId:Ljava/lang/String;

.field private publicServiceType:Lio/rong/imlib/model/Conversation$ConversationType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 94
    new-instance v0, Lio/rong/imlib/model/PublicServiceProfile$1;

    invoke-direct {v0}, Lio/rong/imlib/model/PublicServiceProfile$1;-><init>()V

    sput-object v0, Lio/rong/imlib/model/PublicServiceProfile;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->name:Ljava/lang/String;

    .line 85
    const-class v0, Landroid/net/Uri;

    invoke-static {p1, v0}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->portraitUri:Landroid/net/Uri;

    .line 86
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceId:Ljava/lang/String;

    .line 87
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->setValue(I)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 88
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->introduction:Ljava/lang/String;

    .line 89
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->isFollowed:Z

    .line 90
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, p0, Lio/rong/imlib/model/PublicServiceProfile;->isGlobal:Z

    .line 91
    const-class v0, Lio/rong/imlib/model/PublicServiceMenu;

    invoke-static {p1, v0}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;Ljava/lang/Class;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/PublicServiceMenu;

    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->menu:Lio/rong/imlib/model/PublicServiceMenu;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 203
    iget-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public getIntroduction()Ljava/lang/String;
    .locals 1

    .line 230
    iget-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->introduction:Ljava/lang/String;

    return-object v0
.end method

.method public getMenu()Lio/rong/imlib/model/PublicServiceMenu;
    .locals 1

    .line 239
    iget-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->menu:Lio/rong/imlib/model/PublicServiceMenu;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPortraitUri()Landroid/net/Uri;
    .locals 1

    .line 122
    iget-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->portraitUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceId:Ljava/lang/String;

    return-object v0
.end method

.method public isFollow()Z
    .locals 1

    .line 185
    iget-boolean v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->isFollowed:Z

    return v0
.end method

.method public isGlobal()Z
    .locals 1

    .line 221
    iget-boolean v0, p0, Lio/rong/imlib/model/PublicServiceProfile;->isGlobal:Z

    return v0
.end method

.method public setExtra(Ljava/lang/String;)V
    .locals 5

    const-string v0, "isGlobal"

    const-string v1, "follow"

    const-string v2, "introduction"

    const-string v3, "menu"

    .line 58
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 59
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 62
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/imlib/model/PublicServiceProfile;->setIntroduction(Ljava/lang/String;)V

    .line 64
    :cond_0
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 65
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lio/rong/imlib/model/PublicServiceProfile;->setIsFollow(Z)V

    .line 67
    :cond_1
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 68
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lio/rong/imlib/model/PublicServiceProfile;->setIsGlobal(Z)V

    .line 70
    :cond_2
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz p1, :cond_3

    .line 72
    :try_start_1
    new-instance p1, Lio/rong/imlib/model/PublicServiceMenu;

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {p1, v0}, Lio/rong/imlib/model/PublicServiceMenu;-><init>(Lorg/json/JSONArray;)V

    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->menu:Lio/rong/imlib/model/PublicServiceMenu;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    const-string v0, "DecodePSMenu"

    .line 74
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 79
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JSONException"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public setIntroduction(Ljava/lang/String;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->introduction:Ljava/lang/String;

    return-void
.end method

.method public setIsFollow(Z)V
    .locals 0

    .line 194
    iput-boolean p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->isFollowed:Z

    return-void
.end method

.method public setIsGlobal(Z)V
    .locals 0

    .line 113
    iput-boolean p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->isGlobal:Z

    return-void
.end method

.method public setMenu(Lio/rong/imlib/model/PublicServiceMenu;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->menu:Lio/rong/imlib/model/PublicServiceMenu;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->name:Ljava/lang/String;

    return-void
.end method

.method public setPortraitUri(Landroid/net/Uri;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->portraitUri:Landroid/net/Uri;

    return-void
.end method

.method public setPublicServiceType(Lio/rong/imlib/model/Conversation$ConversationType;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-void
.end method

.method public setTargetId(Ljava/lang/String;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceId:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 37
    iget-object p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->name:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 38
    iget-object p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->portraitUri:Landroid/net/Uri;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 39
    iget-object p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceId:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 41
    iget-object p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->publicServiceType:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eqz p2, :cond_0

    .line 42
    invoke-virtual {p2}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 44
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 47
    :goto_0
    iget-object p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->introduction:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 48
    iget-boolean p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->isFollowed:Z

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 49
    iget-boolean p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->isGlobal:Z

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 50
    iget-object p2, p0, Lio/rong/imlib/model/PublicServiceProfile;->menu:Lio/rong/imlib/model/PublicServiceMenu;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    return-void
.end method
