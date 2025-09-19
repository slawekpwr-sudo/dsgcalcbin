.class public Lcom/umeng/message/entity/UInAppMessage;
.super Ljava/lang/Object;
.source "UInAppMessage.java"


# static fields
.field public static final CARD_A:I = 0x2

.field public static final CARD_B:I = 0x3

.field public static final CLOSE:Ljava/lang/String; = "go_app"

.field public static final CUSTOM_CARD:I = 0x4

.field public static final GO_ACTIVITY:Ljava/lang/String; = "go_activity"

.field public static final GO_URL:Ljava/lang/String; = "go_url"

.field public static final NONE:Ljava/lang/String; = "none"

.field public static final PLAIN_TAXT_A:I = 0x5

.field public static final PLAIN_TAXT_B:I = 0x6

.field public static final SPLASH_A:I = 0x0

.field public static final SPLASH_B:I = 0x1

.field public static final VIEW_BOTTOM_IMAGE:I = 0x11

.field public static final VIEW_CUSTOM_BUTTON:I = 0x13

.field public static final VIEW_IMAGE:I = 0x10

.field public static final VIEW_PLAIN_TEXT:I = 0x12


# instance fields
.field private a:Lorg/json/JSONObject;

.field public action_activity:Ljava/lang/String;

.field public action_type:Ljava/lang/String;

.field public action_url:Ljava/lang/String;

.field public bottom_action_activity:Ljava/lang/String;

.field public bottom_action_type:Ljava/lang/String;

.field public bottom_action_url:Ljava/lang/String;

.field public bottom_height:I

.field public bottom_image_url:Ljava/lang/String;

.field public bottom_width:I

.field public button_text:Ljava/lang/String;

.field public check_num:Ljava/lang/String;

.field public content:Ljava/lang/String;

.field public customButtonActionType:Ljava/lang/String;

.field public customButtonActivity:Ljava/lang/String;

.field public customButtonUrl:Ljava/lang/String;

.field public display_button:Z

.field public display_name:Ljava/lang/String;

.field public display_time:I

.field public expire_time:Ljava/lang/String;

.field public height:I

.field public image_url:Ljava/lang/String;

.field public msg_id:Ljava/lang/String;

.field public msg_type:I

.field public pduration:I

.field public plainTextActionType:Ljava/lang/String;

.field public plainTextActivity:Ljava/lang/String;

.field public plainTextUrl:Ljava/lang/String;

.field public sduration:I

.field public show_times:I

.field public show_type:I

.field public start_time:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public width:I


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Lcom/umeng/message/entity/UInAppMessage;->a:Lorg/json/JSONObject;

    const-string v0, "msg_id"

    .line 117
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    const-string v0, "msg_type"

    .line 118
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const-string v0, "msg_info"

    .line 119
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "display_button"

    .line 120
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/umeng/message/entity/UInAppMessage;->display_button:Z

    const-string v1, ""

    const-string v2, "display_name"

    .line 121
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UInAppMessage;->display_name:Ljava/lang/String;

    const/4 v2, 0x5

    const-string v3, "display_time"

    .line 122
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/umeng/message/entity/UInAppMessage;->display_time:I

    .line 124
    iget v3, p0, Lcom/umeng/message/entity/UInAppMessage;->msg_type:I

    const-string/jumbo v4, "url"

    const-string v5, "activity"

    const-string v6, "action_type"

    if-eq v3, v2, :cond_0

    const/4 v2, 0x6

    if-ne v3, v2, :cond_1

    :cond_0
    const-string v2, "plain_text"

    .line 125
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "title"

    .line 126
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->title:Ljava/lang/String;

    const-string v3, "content"

    .line 127
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->content:Ljava/lang/String;

    const-string v3, "button_text"

    .line 128
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->button_text:Ljava/lang/String;

    .line 129
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->plainTextActionType:Ljava/lang/String;

    .line 130
    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->plainTextActivity:Ljava/lang/String;

    .line 131
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UInAppMessage;->plainTextUrl:Ljava/lang/String;

    :cond_1
    const-string v2, "image"

    .line 134
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const-string v7, "height"

    const-string/jumbo v8, "width"

    const-string v9, "imageurl"

    if-eqz v3, :cond_2

    .line 135
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 136
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->image_url:Ljava/lang/String;

    .line 137
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/umeng/message/entity/UInAppMessage;->width:I

    .line 138
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/umeng/message/entity/UInAppMessage;->height:I

    .line 139
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->action_type:Ljava/lang/String;

    .line 140
    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->action_activity:Ljava/lang/String;

    .line 141
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UInAppMessage;->action_url:Ljava/lang/String;

    :cond_2
    const-string v2, "bottom_image"

    .line 144
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 145
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 146
    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->bottom_image_url:Ljava/lang/String;

    .line 147
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/umeng/message/entity/UInAppMessage;->bottom_width:I

    .line 148
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/umeng/message/entity/UInAppMessage;->bottom_height:I

    .line 149
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->bottom_action_type:Ljava/lang/String;

    .line 150
    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/umeng/message/entity/UInAppMessage;->bottom_action_activity:Ljava/lang/String;

    .line 151
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UInAppMessage;->bottom_action_url:Ljava/lang/String;

    :cond_3
    const-string v2, "custom_button"

    .line 154
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 155
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 156
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UInAppMessage;->customButtonActionType:Ljava/lang/String;

    .line 157
    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UInAppMessage;->customButtonActivity:Ljava/lang/String;

    .line 158
    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/entity/UInAppMessage;->customButtonUrl:Ljava/lang/String;

    :cond_4
    const-string v0, "policy"

    .line 161
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "show_type"

    .line 162
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/umeng/message/entity/UInAppMessage;->show_type:I

    const-string v0, "show_times"

    .line 163
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/umeng/message/entity/UInAppMessage;->show_times:I

    const-string v0, "start_time"

    .line 164
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/entity/UInAppMessage;->start_time:Ljava/lang/String;

    const-string v0, "expire_time"

    .line 165
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/entity/UInAppMessage;->expire_time:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getRaw()Lorg/json/JSONObject;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/umeng/message/entity/UInAppMessage;->a:Lorg/json/JSONObject;

    return-object v0
.end method
