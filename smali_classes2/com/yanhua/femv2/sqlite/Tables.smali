.class public Lcom/yanhua/femv2/sqlite/Tables;
.super Ljava/lang/Object;
.source "Tables.java"


# static fields
.field public static final ADEPT:Ljava/lang/String; = "adept"

.field public static final FAST_TRANS:Ljava/lang/String; = "fast_trans"

.field public static final GROUP_INFO:Ljava/lang/String; = "group_info"

.field public static final GROUP_MEMBER:Ljava/lang/String; = "group_member"

.field public static final GROUP_MEMBER_STATUS:Ljava/lang/String; = "group_member_status"

.field public static final LOGIN_INFO:Ljava/lang/String; = "login_info"

.field public static final PUSHMSG:Ljava/lang/String; = "pushmsg"

.field public static final SERVICE:Ljava/lang/String; = "service"

.field public static final SERVICE_TIME:Ljava/lang/String; = "service_time"

.field public static final TABLE_LIST:[Ljava/lang/String;

.field public static final USER_ADEPT:Ljava/lang/String; = "user_adept"

.field public static final USER_INFO:Ljava/lang/String; = "user_info"

.field public static final USER_RELATION:Ljava/lang/String; = "user_relation"

.field public static final USER_ROLE:Ljava/lang/String; = "user_role"

.field public static final USER_SERVICE:Ljava/lang/String; = "user_service"


# direct methods
.method static constructor <clinit>()V
    .locals 13

    const-string v0, "adept"

    const-string v1, "fast_trans"

    const-string v2, "group_info"

    const-string v3, "group_member"

    const-string v4, "group_member_status"

    const-string v5, "login_info"

    const-string v6, "service"

    const-string v7, "service_time"

    const-string v8, "user_adept"

    const-string v9, "user_info"

    const-string v10, "user_relation"

    const-string v11, "user_role"

    const-string v12, "user_service"

    .line 33
    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/sqlite/Tables;->TABLE_LIST:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
