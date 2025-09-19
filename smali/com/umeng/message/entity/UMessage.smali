.class public Lcom/umeng/message/entity/UMessage;
.super Ljava/lang/Object;
.source "UMessage.java"


# static fields
.field public static final DISPLAY_TYPE_CUSTOM:Ljava/lang/String; = "custom"

.field public static final DISPLAY_TYPE_NOTIFICATION:Ljava/lang/String; = "notification"

.field public static final NOTIFICATION_GO_ACTIVITY:Ljava/lang/String; = "go_activity"

.field public static final NOTIFICATION_GO_APP:Ljava/lang/String; = "go_app"

.field public static final NOTIFICATION_GO_CUSTOM:Ljava/lang/String; = "go_custom"

.field public static final NOTIFICATION_GO_URL:Ljava/lang/String; = "go_url"


# instance fields
.field private final a:Lorg/json/JSONObject;

.field public activity:Ljava/lang/String;

.field public after_open:Ljava/lang/String;

.field public alias:Ljava/lang/String;

.field public bar_image:Ljava/lang/String;

.field public builder_id:I

.field public clicked:Z

.field public custom:Ljava/lang/String;

.field public dismiss:Z

.field public display_type:Ljava/lang/String;

.field public expand_image:Ljava/lang/String;

.field public extra:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public icon:Ljava/lang/String;

.field public img:Ljava/lang/String;

.field public isAction:Z

.field public largeIcon:Ljava/lang/String;

.field public message_id:Ljava/lang/String;

.field public msg_id:Ljava/lang/String;

.field public play_lights:Z

.field public play_sound:Z

.field public play_vibrate:Z

.field public pulledWho:Ljava/lang/String;

.field public pulled_package:Ljava/lang/String;

.field public pulled_service:Ljava/lang/String;

.field public random_min:J

.field public recall:Ljava/lang/String;

.field public screen_on:Z

.field public sound:Ljava/lang/String;

.field public task_id:Ljava/lang/String;

.field public text:Ljava/lang/String;

.field public ticker:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 4

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    iput-object p1, p0, Lcom/umeng/message/entity/UMessage;->a:Lorg/json/JSONObject;

    const-string v0, "msg_id"

    .line 135
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/entity/UMessage;->msg_id:Ljava/lang/String;

    const-string v0, "display_type"

    .line 136
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/entity/UMessage;->display_type:Ljava/lang/String;

    const-string v0, "alias"

    .line 137
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/entity/UMessage;->alias:Ljava/lang/String;

    const-string v0, "random_min"

    .line 138
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/umeng/message/entity/UMessage;->random_min:J

    const-string v0, "body"

    .line 140
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "ticker"

    .line 142
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/umeng/message/entity/UMessage;->ticker:Ljava/lang/String;

    const-string v1, "title"

    .line 143
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/umeng/message/entity/UMessage;->title:Ljava/lang/String;

    const-string v1, "text"

    .line 144
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/umeng/message/entity/UMessage;->text:Ljava/lang/String;

    const/4 v1, 0x1

    const-string v2, "play_vibrate"

    .line 145
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/umeng/message/entity/UMessage;->play_vibrate:Z

    const-string v2, "play_lights"

    .line 146
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/umeng/message/entity/UMessage;->play_lights:Z

    const-string v2, "play_sound"

    .line 147
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/umeng/message/entity/UMessage;->play_sound:Z

    const/4 v1, 0x0

    const-string v2, "screen_on"

    .line 148
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/umeng/message/entity/UMessage;->screen_on:Z

    const-string/jumbo v2, "url"

    .line 150
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->url:Ljava/lang/String;

    const-string v2, "img"

    .line 151
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->img:Ljava/lang/String;

    const-string v2, "sound"

    .line 152
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->sound:Ljava/lang/String;

    const-string v2, "icon"

    .line 153
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->icon:Ljava/lang/String;

    const-string v2, "after_open"

    .line 154
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->after_open:Ljava/lang/String;

    const-string v2, "largeIcon"

    .line 155
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->largeIcon:Ljava/lang/String;

    const-string v2, "activity"

    .line 156
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->activity:Ljava/lang/String;

    const-string v2, "custom"

    .line 157
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->custom:Ljava/lang/String;

    const-string v2, "recall"

    .line 158
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->recall:Ljava/lang/String;

    const-string v2, "bar_image"

    .line 160
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->bar_image:Ljava/lang/String;

    const-string v2, "expand_image"

    .line 161
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/umeng/message/entity/UMessage;->expand_image:Ljava/lang/String;

    const-string v2, "builder_id"

    .line 163
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/umeng/message/entity/UMessage;->builder_id:I

    const-string v2, "isAction"

    .line 165
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/umeng/message/entity/UMessage;->isAction:Z

    const-string v1, "pulled_service"

    .line 166
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/umeng/message/entity/UMessage;->pulled_service:Ljava/lang/String;

    const-string v1, "pulled_package"

    .line 167
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/umeng/message/entity/UMessage;->pulled_package:Ljava/lang/String;

    const-string v1, "pa"

    .line 168
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/entity/UMessage;->pulledWho:Ljava/lang/String;

    :cond_0
    const-string v0, "extra"

    .line 170
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 171
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 172
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/entity/UMessage;->extra:Ljava/util/Map;

    .line 173
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 174
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 175
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 176
    iget-object v2, p0, Lcom/umeng/message/entity/UMessage;->extra:Ljava/util/Map;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getRaw()Lorg/json/JSONObject;
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/umeng/message/entity/UMessage;->a:Lorg/json/JSONObject;

    return-object v0
.end method

.method public hasResourceFromInternet()Z
    .locals 1

    .line 186
    invoke-virtual {p0}, Lcom/umeng/message/entity/UMessage;->isLargeIconFromInternet()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/umeng/message/entity/UMessage;->isSoundFromInternet()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/umeng/message/entity/UMessage;->bar_image:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/umeng/message/entity/UMessage;->expand_image:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isLargeIconFromInternet()Z
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/umeng/message/entity/UMessage;->img:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isSoundFromInternet()Z
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/umeng/message/entity/UMessage;->sound:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/umeng/message/entity/UMessage;->sound:Ljava/lang/String;

    const-string v1, "http://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/umeng/message/entity/UMessage;->sound:Ljava/lang/String;

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
