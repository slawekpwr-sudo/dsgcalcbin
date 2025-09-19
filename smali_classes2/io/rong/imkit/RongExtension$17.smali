.class synthetic Lio/rong/imkit/RongExtension$17;
.super Ljava/lang/Object;
.source "RongExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/RongExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$rong$imkit$InputBar$Style:[I

.field static final synthetic $SwitchMap$io$rong$imlib$model$CustomServiceMode:[I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 350
    invoke-static {}, Lio/rong/imlib/model/CustomServiceMode;->values()[Lio/rong/imlib/model/CustomServiceMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imlib$model$CustomServiceMode:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imlib$model$CustomServiceMode:[I

    sget-object v2, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_NO_SERVICE:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v2}, Lio/rong/imlib/model/CustomServiceMode;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imlib$model$CustomServiceMode:[I

    sget-object v3, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v3}, Lio/rong/imlib/model/CustomServiceMode;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imlib$model$CustomServiceMode:[I

    sget-object v4, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v4}, Lio/rong/imlib/model/CustomServiceMode;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imlib$model$CustomServiceMode:[I

    sget-object v5, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_ROBOT:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v5}, Lio/rong/imlib/model/CustomServiceMode;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    const/4 v4, 0x5

    :try_start_4
    sget-object v5, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imlib$model$CustomServiceMode:[I

    sget-object v6, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_ROBOT_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v6}, Lio/rong/imlib/model/CustomServiceMode;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    .line 169
    :catch_4
    invoke-static {}, Lio/rong/imkit/InputBar$Style;->values()[Lio/rong/imkit/InputBar$Style;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [I

    sput-object v5, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imkit$InputBar$Style:[I

    :try_start_5
    sget-object v5, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imkit$InputBar$Style:[I

    sget-object v6, Lio/rong/imkit/InputBar$Style;->STYLE_SWITCH_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;

    invoke-virtual {v6}, Lio/rong/imkit/InputBar$Style;->ordinal()I

    move-result v6

    aput v0, v5, v6
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v0, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imkit$InputBar$Style:[I

    sget-object v5, Lio/rong/imkit/InputBar$Style;->STYLE_CONTAINER:Lio/rong/imkit/InputBar$Style;

    invoke-virtual {v5}, Lio/rong/imkit/InputBar$Style;->ordinal()I

    move-result v5

    aput v1, v0, v5
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v0, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imkit$InputBar$Style:[I

    sget-object v1, Lio/rong/imkit/InputBar$Style;->STYLE_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;

    invoke-virtual {v1}, Lio/rong/imkit/InputBar$Style;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imkit$InputBar$Style:[I

    sget-object v1, Lio/rong/imkit/InputBar$Style;->STYLE_EXTENSION_CONTAINER:Lio/rong/imkit/InputBar$Style;

    invoke-virtual {v1}, Lio/rong/imkit/InputBar$Style;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lio/rong/imkit/RongExtension$17;->$SwitchMap$io$rong$imkit$InputBar$Style:[I

    sget-object v1, Lio/rong/imkit/InputBar$Style;->STYLE_SWITCH_CONTAINER:Lio/rong/imkit/InputBar$Style;

    invoke-virtual {v1}, Lio/rong/imkit/InputBar$Style;->ordinal()I

    move-result v1

    aput v4, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    return-void
.end method
