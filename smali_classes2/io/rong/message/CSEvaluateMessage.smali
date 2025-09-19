.class public Lio/rong/message/CSEvaluateMessage;
.super Lio/rong/imlib/model/MessageContent;
.source "CSEvaluateMessage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/message/CSEvaluateMessage$Builder;
    }
.end annotation

.annotation runtime Lio/rong/imlib/MessageTag;
    flag = 0x0
    value = "RC:CsEva"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lio/rong/message/CSEvaluateMessage;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CSEvaluateMessage"


# instance fields
.field private extra:Ljava/lang/String;

.field private pid:Ljava/lang/String;

.field private sid:Ljava/lang/String;

.field private source:I

.field private status:I

.field private suggest:Ljava/lang/String;

.field private tablets:Ljava/lang/String;

.field private type:I

.field private uid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 239
    new-instance v0, Lio/rong/message/CSEvaluateMessage$1;

    invoke-direct {v0}, Lio/rong/message/CSEvaluateMessage$1;-><init>()V

    sput-object v0, Lio/rong/message/CSEvaluateMessage;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const/4 v0, -0x1

    .line 29
    iput v0, p0, Lio/rong/message/CSEvaluateMessage;->status:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 169
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const/4 v0, -0x1

    .line 29
    iput v0, p0, Lio/rong/message/CSEvaluateMessage;->status:I

    .line 170
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSEvaluateMessage;->sid:Ljava/lang/String;

    .line 171
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSEvaluateMessage;->uid:Ljava/lang/String;

    .line 172
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSEvaluateMessage;->pid:Ljava/lang/String;

    .line 173
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSEvaluateMessage;->source:I

    .line 174
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSEvaluateMessage;->suggest:Ljava/lang/String;

    .line 175
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSEvaluateMessage;->status:I

    .line 176
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readIntFromParcel(Landroid/os/Parcel;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lio/rong/message/CSEvaluateMessage;->type:I

    .line 177
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/message/CSEvaluateMessage;->tablets:Ljava/lang/String;

    .line 178
    invoke-static {p1}, Lio/rong/common/ParcelUtils;->readFromParcel(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/message/CSEvaluateMessage;->extra:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/message/CSEvaluateMessage$1;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lio/rong/message/CSEvaluateMessage;-><init>()V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lio/rong/imlib/model/MessageContent;-><init>()V

    const/4 p1, -0x1

    .line 29
    iput p1, p0, Lio/rong/message/CSEvaluateMessage;->status:I

    return-void
.end method

.method static synthetic access$102(Lio/rong/message/CSEvaluateMessage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lio/rong/message/CSEvaluateMessage;->sid:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(Lio/rong/message/CSEvaluateMessage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lio/rong/message/CSEvaluateMessage;->pid:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$302(Lio/rong/message/CSEvaluateMessage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lio/rong/message/CSEvaluateMessage;->uid:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(Lio/rong/message/CSEvaluateMessage;I)I
    .locals 0

    .line 21
    iput p1, p0, Lio/rong/message/CSEvaluateMessage;->source:I

    return p1
.end method

.method static synthetic access$502(Lio/rong/message/CSEvaluateMessage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lio/rong/message/CSEvaluateMessage;->suggest:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$602(Lio/rong/message/CSEvaluateMessage;I)I
    .locals 0

    .line 21
    iput p1, p0, Lio/rong/message/CSEvaluateMessage;->status:I

    return p1
.end method

.method static synthetic access$702(Lio/rong/message/CSEvaluateMessage;I)I
    .locals 0

    .line 21
    iput p1, p0, Lio/rong/message/CSEvaluateMessage;->type:I

    return p1
.end method

.method static synthetic access$802(Lio/rong/message/CSEvaluateMessage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lio/rong/message/CSEvaluateMessage;->tablets:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$902(Lio/rong/message/CSEvaluateMessage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lio/rong/message/CSEvaluateMessage;->extra:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public encode()[B
    .locals 4

    .line 217
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "uid"

    .line 219
    iget-object v2, p0, Lio/rong/message/CSEvaluateMessage;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sid"

    .line 220
    iget-object v2, p0, Lio/rong/message/CSEvaluateMessage;->sid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "pid"

    .line 221
    iget-object v2, p0, Lio/rong/message/CSEvaluateMessage;->pid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "source"

    .line 222
    iget v2, p0, Lio/rong/message/CSEvaluateMessage;->source:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "suggest"

    .line 223
    iget-object v2, p0, Lio/rong/message/CSEvaluateMessage;->suggest:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "isresolve"

    .line 224
    iget v2, p0, Lio/rong/message/CSEvaluateMessage;->status:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "type"

    .line 225
    iget v2, p0, Lio/rong/message/CSEvaluateMessage;->type:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "tag"

    .line 226
    iget-object v2, p0, Lio/rong/message/CSEvaluateMessage;->tablets:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 228
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "JSONException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CSEvaluateMessage"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 234
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 199
    iget-object p2, p0, Lio/rong/message/CSEvaluateMessage;->sid:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 200
    iget-object p2, p0, Lio/rong/message/CSEvaluateMessage;->uid:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 201
    iget-object p2, p0, Lio/rong/message/CSEvaluateMessage;->pid:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 202
    iget p2, p0, Lio/rong/message/CSEvaluateMessage;->source:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 203
    iget-object p2, p0, Lio/rong/message/CSEvaluateMessage;->suggest:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 204
    iget p2, p0, Lio/rong/message/CSEvaluateMessage;->status:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 205
    iget p2, p0, Lio/rong/message/CSEvaluateMessage;->type:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/Integer;)V

    .line 206
    iget-object p2, p0, Lio/rong/message/CSEvaluateMessage;->tablets:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 207
    iget-object p2, p0, Lio/rong/message/CSEvaluateMessage;->extra:Ljava/lang/String;

    invoke-static {p1, p2}, Lio/rong/common/ParcelUtils;->writeToParcel(Landroid/os/Parcel;Ljava/lang/String;)V

    return-void
.end method
