.class public Lcom/yanhua/femv2/sqlite/CreateTableStmt;
.super Ljava/lang/Object;
.source "CreateTableStmt.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAdeptTableCreateStmt()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "adept"

    aput-object v2, v0, v1

    const-string v1, "id"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v2, 0x2

    const-string v3, "name"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "logo"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "create_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    const-string v3, "modify_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer not null, %s TEXT not null, %s TEXT not null, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s));"

    .line 48
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getFastTransFlagTableCreateStmt()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "fast_trans"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "id"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "flag"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "create_dt"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "modify_dt"

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s TEXT primary key, %s Integer default 0, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')));"

    .line 11
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getGroupInfoTableCreateStmt()Ljava/lang/String;
    .locals 4

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "group_info"

    aput-object v2, v0, v1

    const-string v1, "id_a"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v2, 0x2

    const-string v3, "id_b"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "count"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "nick_name"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    const-string v3, "avatar"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    const-string v3, "create_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x7

    const-string v3, "modify_dt"

    aput-object v3, v0, v2

    const/16 v2, 0x8

    aput-object v1, v0, v2

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s Integer, %s Integer default 0, %s TEXT, %s TEXT, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s));"

    .line 200
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getGroupMemberStatusTableCreateStmt()Ljava/lang/String;
    .locals 5

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "group_member_status"

    aput-object v2, v0, v1

    const-string v1, "id_a"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v2, "id_b"

    const/4 v3, 0x2

    aput-object v2, v0, v3

    const/4 v3, 0x3

    const-string v4, "banned"

    aput-object v4, v0, v3

    const/4 v3, 0x4

    const-string v4, "confinement"

    aput-object v4, v0, v3

    const/4 v3, 0x5

    const-string v4, "create_dt"

    aput-object v4, v0, v3

    const/4 v3, 0x6

    const-string v4, "modify_dt"

    aput-object v4, v0, v3

    const/4 v3, 0x7

    aput-object v1, v0, v3

    const/16 v1, 0x8

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s Integer, %s Integer default 0, %s Integer default 0, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s, %s));"

    .line 238
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getGroupMemberTableCreateStmt()Ljava/lang/String;
    .locals 5

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "group_member"

    aput-object v2, v0, v1

    const-string v1, "id_a"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v2, "id_b"

    const/4 v3, 0x2

    aput-object v2, v0, v3

    const/4 v3, 0x3

    const-string v4, "create_dt"

    aput-object v4, v0, v3

    const/4 v3, 0x4

    const-string v4, "modify_dt"

    aput-object v4, v0, v3

    const/4 v3, 0x5

    aput-object v1, v0, v3

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s Integer, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s, %s));"

    .line 222
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getLoginHistoryTableCreateStmt()Ljava/lang/String;
    .locals 5

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "login_info"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "type"

    aput-object v2, v0, v1

    const-string v1, "zone"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v2, "account"

    const/4 v3, 0x3

    aput-object v2, v0, v3

    const/4 v3, 0x4

    const-string v4, "password"

    aput-object v4, v0, v3

    const/4 v3, 0x5

    const-string v4, "id"

    aput-object v4, v0, v3

    const/4 v3, 0x6

    const-string v4, "create_dt"

    aput-object v4, v0, v3

    const/4 v3, 0x7

    const-string v4, "modify_dt"

    aput-object v4, v0, v3

    const/16 v3, 0x8

    aput-object v1, v0, v3

    const/16 v1, 0x9

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer default 1, %s Integer default 0, %s TEXT not null, %s TEXT not null, %s Integer default 0, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s, %s));"

    .line 25
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPushMsgTableCreateStmt()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "pushmsg"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "pushmsg_title"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "pushmsg_content"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "pushmsg_url"

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s TEXT, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\'))); "

    .line 259
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getServiceTableCreateStmt()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "service"

    aput-object v2, v0, v1

    const-string v1, "id"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v2, 0x2

    const-string v3, "name"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "create_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "modify_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer not null, %s TEXT not null, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s));"

    .line 66
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getServiceTimeTableCreateStmt()Ljava/lang/String;
    .locals 4

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "service_time"

    aput-object v2, v0, v1

    const-string v1, "id"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v2, 0x2

    const-string v3, "time_start"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "time_end"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "description"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    const-string v3, "create_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    const-string v3, "modify_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x7

    aput-object v1, v0, v2

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer not null, %s TEXT default \'00:00\', %s TEXT default \'23:59\', %s TEXT default \'\', %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s));"

    .line 82
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserAdeptTableCreateStmt()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "user_adept"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "id_a"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "id_b"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "create_dt"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "modify_dt"

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s Integer, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\'))); "

    .line 155
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserInfoTableCreateStmt()Ljava/lang/String;
    .locals 4

    const/16 v0, 0xf

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "user_info"

    aput-object v2, v0, v1

    const-string v1, "id"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v2, 0x2

    const-string v3, "account"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "nick_name"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "avatar"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    const-string v3, "real_name"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    const-string v3, "sex"

    aput-object v3, v0, v2

    const/4 v2, 0x7

    const-string v3, "company"

    aput-object v3, v0, v2

    const/16 v2, 0x8

    const-string v3, "address"

    aput-object v3, v0, v2

    const/16 v2, 0x9

    const-string v3, "email"

    aput-object v3, v0, v2

    const/16 v2, 0xa

    const-string v3, "contact"

    aput-object v3, v0, v2

    const/16 v2, 0xb

    const-string v3, "zone"

    aput-object v3, v0, v2

    const/16 v2, 0xc

    const-string v3, "create_dt"

    aput-object v3, v0, v2

    const/16 v2, 0xd

    const-string v3, "modify_dt"

    aput-object v3, v0, v2

    const/16 v2, 0xe

    aput-object v1, v0, v2

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s TEXT, %s TEXT not null, %s TEXT not null, %s TEXT, %s Integer default 2, %s TEXT, %s TEXT, %s TEXT, %s TEXT, %s Integer default 0, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s));"

    .line 121
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserRelationTableCreateStmt()Ljava/lang/String;
    .locals 5

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "user_relation"

    aput-object v2, v0, v1

    const-string v1, "id_a"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v2, "id_b"

    const/4 v3, 0x2

    aput-object v2, v0, v3

    const/4 v3, 0x3

    const-string v4, "relation"

    aput-object v4, v0, v3

    const/4 v3, 0x4

    const-string v4, "create_dt"

    aput-object v4, v0, v3

    const/4 v3, 0x5

    const-string v4, "modify_dt"

    aput-object v4, v0, v3

    const/4 v3, 0x6

    aput-object v1, v0, v3

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s Integer, %s Integer, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s, %s));"

    .line 102
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserRoleTableCreateStmt()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "user_role"

    aput-object v2, v0, v1

    const-string v1, "id"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v2, 0x2

    const-string v3, "role"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "create_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "modify_dt"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s Integer, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\')), primary key(%s));"

    .line 183
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUserServiceTableCreateStmt()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "user_service"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "id_a"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "id_b"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "create_dt"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "modify_dt"

    aput-object v2, v0, v1

    const-string v1, "CREATE TABLE IF NOT EXISTS %s (%s Integer, %s Integer, %s TEXT default (datetime(\'now\', \'localtime\')), %s TEXT default (datetime(\'now\', \'localtime\'))); "

    .line 169
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
