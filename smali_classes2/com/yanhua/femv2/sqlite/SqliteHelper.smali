.class public Lcom/yanhua/femv2/sqlite/SqliteHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "SqliteHelper.java"

# interfaces
.implements Lcom/yanhua/femv2/sqlite/IDBFunctions;


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static mInstance:Lcom/yanhua/femv2/sqlite/SqliteHelper;


# instance fields
.field private isCheck:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/yanhua/femv2/sqlite/SqliteHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 7

    .line 39
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isCheck:Z

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 40
    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->init(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V
    .locals 1

    .line 45
    invoke-direct/range {p0 .. p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isCheck:Z

    .line 46
    invoke-direct/range {p0 .. p5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->init(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V

    return-void
.end method

.method private array2string([I)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_2

    .line 819
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 821
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 822
    aget v2, p1, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 823
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    const-string v2, ","

    .line 824
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 825
    aget v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 827
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_1
    const-string p1, ""

    return-object p1
.end method

.method private checkTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V
    .locals 6

    const-string v0, "Check table %s end<<.........<<"

    .line 978
    sget-object v1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p2, v3, v4

    const-string v5, "Check table %s start>>.........>>"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, -0x1

    .line 980
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v3, "service"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x2

    goto/16 :goto_0

    :sswitch_1
    const-string v3, "user_adept"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x6

    goto/16 :goto_0

    :sswitch_2
    const-string v3, "group_info"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v1, 0x9

    goto/16 :goto_0

    :sswitch_3
    const-string v3, "group_member_status"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v1, 0xb

    goto :goto_0

    :sswitch_4
    const-string v3, "service_time"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :sswitch_5
    const-string v3, "user_role"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :sswitch_6
    const-string v3, "user_info"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x5

    goto :goto_0

    :sswitch_7
    const-string v3, "adept"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :sswitch_8
    const-string v3, "group_member"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v1, 0xa

    goto :goto_0

    :sswitch_9
    const-string v3, "user_relation"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :sswitch_a
    const-string v3, "user_service"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x7

    goto :goto_0

    :sswitch_b
    const-string v3, "fast_trans"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v1, 0xc

    goto :goto_0

    :sswitch_c
    const-string v3, "login_info"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 1021
    sget-object p1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    goto/16 :goto_1

    .line 1018
    :pswitch_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getFastTransFlagTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1015
    :pswitch_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getGroupMemberStatusTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1012
    :pswitch_2
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getGroupMemberTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1009
    :pswitch_3
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getGroupInfoTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1006
    :pswitch_4
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getUserRoleTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1003
    :pswitch_5
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getUserServiceTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1000
    :pswitch_6
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getUserAdeptTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_2

    .line 997
    :pswitch_7
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getUserInfoTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_2

    .line 994
    :pswitch_8
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getUserRelationTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_2

    .line 991
    :pswitch_9
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getServiceTimeTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_2

    .line 988
    :pswitch_a
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getServiceTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_2

    .line 985
    :pswitch_b
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getAdeptTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_2

    .line 982
    :pswitch_c
    invoke-static {}, Lcom/yanhua/femv2/sqlite/CreateTableStmt;->getLoginHistoryTableCreateStmt()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_2

    .line 1021
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknow table:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    sget-object p1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p2, v1, v4

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1027
    invoke-virtual {p1}, Landroid/database/SQLException;->printStackTrace()V

    .line 1028
    sget-object v1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Create table error;"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/database/SQLException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    :goto_2
    sget-object p1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p2, v1, v4

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x682f983c -> :sswitch_c
        -0x31a086fb -> :sswitch_b
        -0x2ecca1bf -> :sswitch_a
        -0x1e08ac10 -> :sswitch_9
        -0x16d9eba6 -> :sswitch_8
        0x585e626 -> :sswitch_7
        0x1437d8a2 -> :sswitch_6
        0x143bf46a -> :sswitch_5
        0x15762e17 -> :sswitch_4
        0x2902ff77 -> :sswitch_3
        0x4c6c5e6e -> :sswitch_2
        0x724df0b2 -> :sswitch_1
        0x7643c6b5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private checkTablesForExist(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4

    .line 94
    iget-boolean v0, p0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isCheck:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isCheck:Z

    .line 98
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/sqlite/Tables;->TABLE_LIST:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 99
    invoke-direct {p0, p1, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->checkTable(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 102
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

.method private delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    .line 964
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 966
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, -0x1

    return p1
.end method

.method private getAdeptServiceList(Ljava/lang/String;[I)Lorg/json/JSONArray;
    .locals 4

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 799
    invoke-direct {p0, p1, v0, v0, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    .line 800
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    const-string p2, "%s in(%s)"

    invoke-static {p2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, v0, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method private getExistTableList(Landroid/database/sqlite/SQLiteDatabase;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1080
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "select name from sqlite_master where type=\'table\'"

    .line 1082
    invoke-virtual {p1, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1083
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1084
    invoke-interface {v1, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1086
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1088
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    if-eqz v1, :cond_1

    .line 1091
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 1092
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-object v0
.end method

.method public static getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;
    .locals 1

    .line 36
    sget-object v0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->mInstance:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    return-object v0
.end method

.method private getUserInfo(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "%s=?"

    .line 804
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/String;

    aput-object p2, v0, v2

    const/4 p2, 0x0

    const-string v1, "user_info"

    invoke-direct {p0, v1, p1, v0, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-object p2

    .line 807
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 809
    :try_start_0
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 811
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    return-object p2

    .line 815
    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1
.end method

.method public static init(Landroid/content/Context;)V
    .locals 2

    const-string v0, "yh_db"

    const/4 v1, 0x3

    .line 50
    invoke-static {p0, v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->init(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public static init(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 6

    .line 53
    new-instance v0, Lcom/yanhua/femv2/sqlite/SqliteHelper;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V

    return-void
.end method

.method private init(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V
    .locals 0

    .line 58
    sget-object p1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    const-string p2, "SqliteHelper init"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    sput-object p0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->mInstance:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    return-void
.end method

.method private insert(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J
    .locals 0

    .line 950
    :try_start_0
    invoke-direct {p0, p1, p3, p4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isRecordExist(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 953
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    const/4 p4, 0x0

    .line 954
    invoke-virtual {p3, p1, p4, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p1

    :catch_0
    move-exception p1

    .line 957
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method private insertAndSynUserAdeptServices(Ljava/lang/String;I[I)J
    .locals 17

    move-object/from16 v0, p3

    if-nez v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 783
    :cond_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 784
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "id_a"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v2, 0x2

    new-array v4, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "id_b"

    const/4 v6, 0x1

    aput-object v3, v4, v6

    const-string v7, "%s=? and %s=?"

    .line 785
    invoke-static {v7, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 787
    array-length v7, v0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    if-ge v8, v7, :cond_2

    aget v10, v0, v8

    .line 788
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v1, v3, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    new-array v11, v2, [Ljava/lang/String;

    .line 789
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v5

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v11, v6

    move-object/from16 v10, p0

    move-object/from16 v12, p1

    .line 790
    invoke-direct {v10, v12, v1, v4, v11}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide v13

    const-wide/16 v15, 0x0

    cmp-long v11, v13, v15

    if-lez v11, :cond_1

    add-int/lit8 v9, v9, 0x1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    move-object/from16 v10, p0

    int-to-long v0, v9

    return-wide v0
.end method

.method private insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J
    .locals 2

    .line 933
    :try_start_0
    invoke-direct {p0, p1, p4, p5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isRecordExist(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    .line 934
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-eqz v0, :cond_0

    const-string p3, "modify_dt"

    .line 936
    invoke-static {}, Lcom/yanhua/femv2/utils/DatetimeUtils;->getCurrentDtFull()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 937
    invoke-virtual {v1, p1, p2, p4, p5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    int-to-long p1, p1

    return-wide p1

    .line 939
    :cond_0
    invoke-virtual {p2, p3}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    const/4 p3, 0x0

    .line 940
    invoke-virtual {v1, p1, p3, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p1

    :catch_0
    move-exception p1

    .line 943
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method private isRecordExist(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 0

    .line 1073
    invoke-virtual {p0, p1, p2, p3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectCount(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isTableExist(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "select count(*) from %s where type=\'table\' and name=\'%s\'"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "sqlite_master"

    aput-object v4, v3, v1

    const/4 v4, 0x1

    aput-object p2, v3, v4

    .line 1036
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1039
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1040
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1042
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    :catch_0
    move-exception p1

    if-eqz v0, :cond_2

    .line 1046
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1047
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method private returnArrayToInt(Lorg/json/JSONArray;Ljava/lang/String;)I
    .locals 2

    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    .line 770
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 772
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 774
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    return v0
.end method

.method private returnArrayToObject(Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 757
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 759
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 761
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    return-object v0

    .line 764
    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1
.end method

.method private select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 7

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 926
    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method private select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p4, :cond_1

    .line 907
    array-length v2, p4

    if-lez v2, :cond_1

    .line 908
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 909
    aget-object v3, p4, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    .line 910
    :goto_0
    array-length v4, p4

    if-ge v3, v4, :cond_0

    const-string v4, ","

    .line 911
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 912
    aget-object v4, p4, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 914
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_1

    :cond_1
    const-string p4, "*"

    :goto_1
    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p4, v2, v0

    aput-object p1, v2, v1

    const/4 p1, 0x2

    const-string p4, ""

    if-eqz p2, :cond_2

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p2, v3, v0

    const-string p2, "where %s"

    .line 918
    invoke-static {p2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_2
    move-object p2, p4

    :goto_2
    aput-object p2, v2, p1

    const/4 p1, 0x3

    if-eqz p5, :cond_3

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p5, p2, v0

    const-string v0, "order by %s"

    .line 919
    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_3

    :cond_3
    move-object p2, p4

    :goto_3
    aput-object p2, v2, p1

    const/4 p1, 0x4

    if-eqz p5, :cond_5

    if-eqz p6, :cond_4

    goto :goto_4

    :cond_4
    const-string p6, "ASC"

    goto :goto_4

    :cond_5
    move-object p6, p4

    :goto_4
    aput-object p6, v2, p1

    const-string p1, "select %s from %s %s %s %s;"

    .line 917
    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 922
    invoke-direct {p0, p1, p3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method private select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 9

    .line 863
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const/4 v1, 0x0

    .line 866
    :try_start_0
    invoke-virtual {v0, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 867
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object p2

    .line 868
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 869
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 870
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 871
    array-length v3, p2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_5

    aget-object v5, p2, v4

    .line 872
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 873
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getType(I)I

    move-result v7

    if-eqz v7, :cond_4

    const/4 v8, 0x1

    if-eq v7, v8, :cond_3

    const/4 v8, 0x2

    if-eq v7, v8, :cond_2

    const/4 v8, 0x3

    if-eq v7, v8, :cond_1

    const/4 v8, 0x4

    if-eq v7, v8, :cond_0

    goto :goto_2

    .line 887
    :cond_0
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 884
    :cond_1
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 881
    :cond_2
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getFloat(I)F

    move-result v6

    float-to-double v6, v6

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_2

    .line 878
    :cond_3
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_2

    .line 875
    :cond_4
    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 892
    :cond_5
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 894
    :cond_6
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception p2

    goto :goto_3

    :catch_1
    move-exception p2

    move-object p1, v1

    .line 897
    :goto_3
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    if-eqz p1, :cond_7

    .line 899
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_7
    return-object v1
.end method

.method private synAdeptOrServices(Ljava/lang/String;[I)J
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, v0, v1

    .line 973
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string p2, "%s not in(%s)"

    .line 972
    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 974
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method

.method private update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3

    .line 842
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "modify_dt"

    .line 843
    invoke-static {}, Lcom/yanhua/femv2/utils/DatetimeUtils;->getCurrentDtFull()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 844
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 846
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, -0x1

    return p1
.end method

.method private update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 853
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p5

    .line 854
    invoke-virtual {p5, p1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 856
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, -0x1

    return p1
.end method

.method private update(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    .line 831
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 832
    instance-of v1, p3, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 833
    check-cast p3, Ljava/lang/String;

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 834
    :cond_0
    instance-of v1, p3, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 835
    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 837
    :goto_0
    invoke-direct {p0, p1, v0, p4, p5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method


# virtual methods
.method public bannedGroupMembers(I[IZ)I
    .locals 1

    const-string v0, "banned"

    .line 663
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->groupMemberStatus(Ljava/lang/String;I[IZ)I

    move-result p1

    return p1
.end method

.method public confinementGroupMembers(I[IZ)I
    .locals 1

    const-string v0, "confinement"

    .line 668
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->groupMemberStatus(Ljava/lang/String;I[IZ)I

    move-result p1

    return p1
.end method

.method public creatPushMsgTable()V
    .locals 2

    .line 1143
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "CREATE TABLE IF NOT EXISTS pushmsg(id Integer primary key,pushmsg_title TEXT,pushmsg_type TEXT,pushmsg_read TEXT,pushmsg_url TEXT,pushmsg_content TEXT)"

    .line 1151
    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public deleteFastTrans([I)I
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, v0, v1

    .line 727
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "%s in(%s)"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "fast_trans"

    const/4 v1, 0x0

    .line 728
    invoke-direct {p0, v0, p1, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public deleteGroupInfo([I)I
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 647
    array-length v1, p1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "id_a"

    aput-object v4, v3, v0

    .line 650
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    const-string v5, "%s not in(%s)"

    .line 649
    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    const-string v7, "group_info"

    invoke-direct {p0, v7, v3, v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_1

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v4, v3, v0

    .line 653
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v2

    .line 652
    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "group_member"

    invoke-direct {p0, v7, v3, v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    const/4 v7, -0x1

    if-le v3, v7, :cond_1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v0

    .line 656
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    .line 655
    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "group_member_status"

    invoke-direct {p0, v0, p1, v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    :cond_1
    return v3

    :cond_2
    :goto_0
    return v0
.end method

.method public deleteGroupMembers(I[I)I
    .locals 4

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 638
    array-length v1, p2

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "id_a"

    aput-object v3, v1, v0

    const-string v3, "id_b"

    aput-object v3, v1, v2

    const/4 v3, 0x2

    .line 641
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v3

    const-string p2, "%s=? and %s in(%s)"

    .line 640
    invoke-static {p2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array v1, v2, [Ljava/lang/String;

    .line 642
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    const-string p1, "group_member"

    .line 640
    invoke-direct {p0, p1, p2, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method public dropTables(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;)V
    .locals 6

    if-nez p1, :cond_0

    .line 190
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 191
    :cond_0
    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p2, v2

    const-string v4, "drop table %s"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v1

    .line 192
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 195
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public getAddedGroupInfoList(I)Lorg/json/JSONArray;
    .locals 5

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "group_info"

    aput-object v2, v0, v1

    const-string v2, "id_a"

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/4 v4, 0x2

    aput-object v2, v0, v4

    const/4 v2, 0x3

    const-string v4, "group_member"

    aput-object v4, v0, v2

    const/4 v2, 0x4

    const-string v4, "id_b"

    aput-object v4, v0, v2

    const-string v2, "select * from %s where %s in(select %s from %s where %s=?);"

    .line 569
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/String;

    .line 571
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-direct {p0, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getAdeptsList([I)Lorg/json/JSONArray;
    .locals 1

    const-string v0, "adept"

    .line 471
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getAdeptServiceList(Ljava/lang/String;[I)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getFastTransFlag(I)I
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 720
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    .line 721
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "fast_trans"

    const/4 v2, 0x0

    .line 720
    invoke-direct {p0, p1, v1, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v0, "flag"

    .line 722
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->returnArrayToInt(Lorg/json/JSONArray;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getFriendList(I)Lorg/json/JSONArray;
    .locals 7

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "id"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v3, 0x1

    const-string v4, "id_b"

    aput-object v4, v0, v3

    const/4 v4, 0x2

    const-string v5, "user_relation"

    aput-object v5, v0, v4

    const/4 v5, 0x3

    const-string v6, "id_a"

    aput-object v6, v0, v5

    const/4 v5, 0x4

    const-string v6, "relation"

    aput-object v6, v0, v5

    const-string v5, "%s in (select %s from %s where %s=? and %s=?)"

    .line 352
    invoke-static {v5, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v5, v4, [Ljava/lang/String;

    .line 354
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v2

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v3

    const-string p1, "nick_name"

    const-string v2, "account"

    const-string v3, "avatar"

    filled-new-array {v1, p1, v2, v3}, [Ljava/lang/String;

    move-result-object p1

    const-string v1, "user_info"

    .line 352
    invoke-direct {p0, v1, v0, v5, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getGroupInfo(I)Lorg/json/JSONObject;
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id_a"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 541
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    .line 542
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "group_info"

    const/4 v2, 0x0

    .line 541
    invoke-direct {p0, p1, v1, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 543
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->returnArrayToObject(Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getGroupInfoList(ZI)Lorg/json/JSONArray;
    .locals 15

    move-object v1, p0

    const-string v0, "id_a"

    const/4 v2, 0x0

    const-string v3, "group_info"

    .line 548
    invoke-direct {p0, v3, v2, v2, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_0

    return-object v2

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 551
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_3

    .line 553
    :try_start_0
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 554
    invoke-static {v6, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    if-eqz p1, :cond_2

    const-string v8, "group_add_state"

    const-string v9, "group_member"

    const-string v10, "%s=? and %s=?"

    const/4 v11, 0x2

    new-array v12, v11, [Ljava/lang/Object;

    aput-object v0, v12, v4

    const-string v13, "id_b"

    const/4 v14, 0x1

    aput-object v13, v12, v14

    .line 557
    invoke-static {v10, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-array v11, v11, [Ljava/lang/String;

    aput-object v7, v11, v4

    .line 558
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v14

    .line 556
    invoke-direct {p0, v9, v10, v11}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isRecordExist(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    :goto_1
    invoke-virtual {v6, v8, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 560
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    return-object v2

    :cond_3
    return-object v3
.end method

.method public getGroupMemberLimitStatus(II)Lorg/json/JSONObject;
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id_a"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "id_b"

    aput-object v4, v1, v3

    const-string v4, "%s=? and %s=?"

    .line 673
    invoke-static {v4, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    .line 674
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    const/4 p1, 0x0

    const-string p2, "group_member_status"

    .line 673
    invoke-direct {p0, p2, v1, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    if-nez p2, :cond_0

    return-object p1

    .line 677
    :cond_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v0, v3, :cond_1

    .line 678
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1

    .line 680
    :cond_1
    :try_start_0
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p2

    .line 682
    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    return-object p1
.end method

.method public getGroupMembers(I)Lorg/json/JSONArray;
    .locals 6

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "id"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v3, 0x1

    const-string v4, "nick_name"

    aput-object v4, v0, v3

    const/4 v4, 0x2

    const-string v5, "avatar"

    aput-object v5, v0, v4

    const/4 v4, 0x3

    const-string v5, "user_info"

    aput-object v5, v0, v4

    const/4 v4, 0x4

    aput-object v1, v0, v4

    const/4 v1, 0x5

    const-string v4, "id_b"

    aput-object v4, v0, v1

    const/4 v1, 0x6

    const-string v4, "group_member"

    aput-object v4, v0, v1

    const/4 v1, 0x7

    const-string v4, "id_a"

    aput-object v4, v0, v1

    const-string v1, "select U.%s, U.%s, U.%s from %s as U where U.%s in(select G.%s from %s as G where G.%s=?)"

    .line 582
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/String;

    .line 586
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getGroupMembers(IZ)Lorg/json/JSONArray;
    .locals 5

    if-nez p2, :cond_0

    .line 592
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getGroupMembers(I)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :cond_0
    const/16 p2, 0xc

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "id"

    aput-object v1, p2, v0

    const/4 v2, 0x1

    const-string v3, "nick_name"

    aput-object v3, p2, v2

    const/4 v3, 0x2

    const-string v4, "avatar"

    aput-object v4, p2, v3

    const/4 v3, 0x3

    const-string v4, "role"

    aput-object v4, p2, v3

    const/4 v3, 0x4

    const-string v4, "user_info"

    aput-object v4, p2, v3

    const/4 v3, 0x5

    const-string v4, "user_role"

    aput-object v4, p2, v3

    const/4 v3, 0x6

    aput-object v1, p2, v3

    const/4 v3, 0x7

    const-string v4, "id_b"

    aput-object v4, p2, v3

    const/16 v3, 0x8

    const-string v4, "group_member"

    aput-object v4, p2, v3

    const/16 v3, 0x9

    const-string v4, "id_a"

    aput-object v4, p2, v3

    const/16 v3, 0xa

    aput-object v1, p2, v3

    const/16 v3, 0xb

    aput-object v1, p2, v3

    const-string v1, "select U.%s, U.%s, U.%s, R.%s from %s as U, %s as R where U.%s in(select G.%s from %s as G where G.%s=?) and R.%s=U.%s"

    .line 593
    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array v1, v2, [Ljava/lang/String;

    .line 599
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    invoke-direct {p0, p2, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getLoginInfo(I)Lorg/json/JSONObject;
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 221
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "type"

    const-string v2, "zone"

    const-string v3, "account"

    const-string v4, "password"

    filled-new-array {p1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object p1

    const-string v2, "login_info"

    invoke-direct {p0, v2, v1, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 223
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->returnArrayToObject(Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getLoginInfoList()Lorg/json/JSONArray;
    .locals 9

    const-string v0, "zone"

    const-string v1, "account"

    .line 215
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v3, "login_info"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v7, "modify_dt"

    const-string v8, "DESC"

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public getMakeFriendList(I)Lorg/json/JSONArray;
    .locals 10

    const/16 v0, 0xf

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, v0, v1

    const/4 v3, 0x1

    const-string v4, "nick_name"

    aput-object v4, v0, v3

    const/4 v4, 0x2

    const-string v5, "avatar"

    aput-object v5, v0, v4

    const-string v5, "relation"

    const/4 v6, 0x3

    aput-object v5, v0, v6

    const/4 v7, 0x4

    const-string v8, "user_info"

    aput-object v8, v0, v7

    const-string v7, "user_relation"

    const/4 v8, 0x5

    aput-object v7, v0, v8

    const/4 v8, 0x6

    aput-object v2, v0, v8

    const-string v8, "id_b"

    const/4 v9, 0x7

    aput-object v8, v0, v9

    const/16 v9, 0x8

    aput-object v7, v0, v9

    const-string v7, "id_a"

    const/16 v9, 0x9

    aput-object v7, v0, v9

    const/16 v9, 0xa

    aput-object v5, v0, v9

    new-array v5, v6, [I

    .line 360
    fill-array-data v5, :array_0

    .line 368
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xb

    aput-object v5, v0, v6

    const/16 v5, 0xc

    aput-object v2, v0, v5

    const/16 v2, 0xd

    aput-object v8, v0, v2

    const/16 v2, 0xe

    aput-object v7, v0, v2

    const-string v2, "select A.%s, A.%s, A.%s, B.%s from %s as A, %s as B where A.%s in(select C.%s from %s as C where C.%s=? and C.%s in(%s)) and A.%s=B.%s and B.%s =?;"

    .line 360
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/String;

    .line 370
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-direct {p0, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1

    :array_0
    .array-data 4
        0x1
        0x3
        0x4
    .end array-data
.end method

.method public getMemberLimitList(I)Lorg/json/JSONArray;
    .locals 10

    const/16 v0, 0x10

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, v0, v1

    const/4 v3, 0x1

    const-string v4, "nick_name"

    aput-object v4, v0, v3

    const/4 v4, 0x2

    const-string v5, "avatar"

    aput-object v5, v0, v4

    const-string v5, "banned"

    const/4 v6, 0x3

    aput-object v5, v0, v6

    const-string v6, "confinement"

    const/4 v7, 0x4

    aput-object v6, v0, v7

    const/4 v7, 0x5

    const-string v8, "user_info"

    aput-object v8, v0, v7

    const-string v7, "group_member_status"

    const/4 v8, 0x6

    aput-object v7, v0, v8

    const/4 v8, 0x7

    aput-object v2, v0, v8

    const-string v8, "id_b"

    const/16 v9, 0x8

    aput-object v8, v0, v9

    const/16 v9, 0x9

    aput-object v7, v0, v9

    const-string v7, "id_a"

    const/16 v9, 0xa

    aput-object v7, v0, v9

    const/16 v9, 0xb

    aput-object v5, v0, v9

    const/16 v5, 0xc

    aput-object v6, v0, v5

    const/16 v5, 0xd

    aput-object v8, v0, v5

    const/16 v5, 0xe

    aput-object v2, v0, v5

    const/16 v2, 0xf

    aput-object v7, v0, v2

    const-string v2, "select U.%s, U.%s, U.%s, S.%s, S.%s from %s as U, %s as S where U.%s in(select %s from %s where %s=? and (%s>0 or %s>0)) and S.%s=U.%s and S.%s=?"

    .line 696
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/String;

    .line 704
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-direct {p0, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getRole(I)I
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 239
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "user_role"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v0, "role"

    .line 240
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->returnArrayToInt(Lorg/json/JSONArray;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getServicesList([I)Lorg/json/JSONArray;
    .locals 1

    const-string v0, "service"

    .line 476
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getAdeptServiceList(Ljava/lang/String;[I)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getUserAdeptsList(I)Lorg/json/JSONArray;
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id_a"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 491
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "user_adept"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getUserIdByRole(I)Lorg/json/JSONArray;
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "user_role"

    aput-object v3, v0, v2

    const/4 v3, 0x2

    const-string v4, "role"

    aput-object v4, v0, v3

    const-string v3, "select %s from %s where %s=?;"

    .line 245
    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/String;

    .line 247
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    .line 245
    invoke-direct {p0, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getUserInfo(I)Lorg/json/JSONObject;
    .locals 1

    .line 333
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "id"

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getUserInfo(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    const-string v0, "account"

    .line 338
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getUserInfoList(I)Lorg/json/JSONArray;
    .locals 6

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, v0, v1

    const/4 v3, 0x1

    const-string v4, "nick_name"

    aput-object v4, v0, v3

    const/4 v4, 0x2

    const-string v5, "avatar"

    aput-object v5, v0, v4

    const/4 v4, 0x3

    const-string v5, "user_info"

    aput-object v5, v0, v4

    const/4 v4, 0x4

    aput-object v2, v0, v4

    const/4 v4, 0x5

    aput-object v2, v0, v4

    const/4 v2, 0x6

    const-string v4, "user_role"

    aput-object v4, v0, v2

    const/4 v2, 0x7

    const-string v4, "role"

    aput-object v4, v0, v2

    const-string v2, "select U.%s, U.%s, U.%s from %s as U where U.%s in(select A.%s from %s as A where A.%s=?)"

    .line 343
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/String;

    .line 347
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    .line 343
    invoke-direct {p0, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public getUserRelation(II)I
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id_a"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "id_b"

    aput-object v4, v1, v3

    const-string v4, "%s=? and %s=?"

    .line 387
    invoke-static {v4, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    .line 388
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    const-string p1, "relation"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p2

    const-string v2, "user_relation"

    .line 387
    invoke-direct {p0, v2, v1, v0, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 390
    invoke-direct {p0, p2, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->returnArrayToInt(Lorg/json/JSONArray;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getUserServiceInfo(I)Lorg/json/JSONObject;
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 521
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    .line 522
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "service_time"

    const/4 v2, 0x0

    .line 521
    invoke-direct {p0, p1, v1, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 523
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->returnArrayToObject(Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getUserServicesList(I)Lorg/json/JSONArray;
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id_a"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 496
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "user_service"

    const/4 v2, 0x0

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public groupMemberStatus(Ljava/lang/String;I[IZ)I
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 733
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 734
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v4, p1

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "id_a"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v6, "id_b"

    const/4 v7, 0x1

    aput-object v6, v3, v7

    .line 736
    invoke-direct {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    aput-object v8, v3, v9

    const-string v8, "%s=? and %s in(%s)"

    .line 735
    invoke-static {v8, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-array v8, v7, [Ljava/lang/String;

    .line 737
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v5

    const-string v10, "group_member_status"

    .line 735
    invoke-direct {v0, v10, v2, v3, v8}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    if-eqz p4, :cond_1

    .line 739
    array-length v8, v1

    if-eq v3, v8, :cond_1

    new-array v8, v9, [Ljava/lang/Object;

    aput-object v4, v8, v5

    aput-object v6, v8, v7

    const-string v11, "%s=? and %s=?"

    .line 740
    invoke-static {v11, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 741
    array-length v11, v1

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    if-ge v12, v11, :cond_2

    aget v14, v1, v12

    new-array v15, v9, [Ljava/lang/String;

    .line 742
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v15, v5

    .line 743
    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v15, v7

    .line 744
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 745
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 746
    invoke-direct {v0, v10, v2, v8, v15}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide v14

    const-wide/16 v16, 0x0

    cmp-long v5, v14, v16

    if-lez v5, :cond_0

    add-int/lit8 v13, v13, 0x1

    :cond_0
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    const/4 v13, 0x0

    :cond_2
    add-int/2addr v3, v13

    return v3
.end method

.method public insertAdept(ILjava/lang/String;Ljava/lang/String;)J
    .locals 6

    .line 438
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 439
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "name"

    .line 440
    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "logo"

    .line 441
    invoke-virtual {v2, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "id"

    invoke-virtual {v3, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p2, 0x1

    new-array v0, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const-string p3, "%s=?"

    .line 443
    invoke-static {p3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v5, p2, [Ljava/lang/String;

    .line 444
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v1

    const-string v1, "adept"

    move-object v0, p0

    .line 445
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertAndSynUserAdepts(I[I)J
    .locals 1

    const-string v0, "user_adept"

    .line 481
    invoke-direct {p0, v0, p1, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAndSynUserAdeptServices(Ljava/lang/String;I[I)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertAndSynUserServices(I[I)J
    .locals 1

    const-string v0, "user_service"

    .line 486
    invoke-direct {p0, v0, p1, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAndSynUserAdeptServices(Ljava/lang/String;I[I)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertFastTrans(II)J
    .locals 6

    .line 709
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 710
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 711
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "flag"

    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 712
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "id"

    invoke-virtual {v3, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p2, 0x1

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v1, v4

    const-string v0, "%s=?"

    .line 713
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-array p2, p2, [Ljava/lang/String;

    .line 714
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v4

    const-string v1, "fast_trans"

    move-object v0, p0

    move-object v4, v5

    move-object v5, p2

    .line 715
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertGroupInfo(IILjava/lang/String;Ljava/lang/String;I)J
    .locals 6

    .line 528
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 529
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "id_b"

    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p2, "nick_name"

    .line 530
    invoke-virtual {v2, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "avatar"

    .line 531
    invoke-virtual {v2, p2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "count"

    invoke-virtual {v2, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 533
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 534
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "id_a"

    invoke-virtual {v3, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p2, 0x1

    new-array p4, p2, [Ljava/lang/Object;

    const/4 p5, 0x0

    aput-object p3, p4, p5

    const-string p3, "%s=?"

    .line 536
    invoke-static {p3, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v5, p2, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, p5

    const-string v1, "group_info"

    move-object v0, p0

    .line 535
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertGroupMembers(I[I)J
    .locals 13

    const-wide/16 v0, 0x0

    if-eqz p2, :cond_3

    .line 615
    array-length v2, p2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    goto :goto_1

    .line 617
    :cond_0
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 618
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "id_a"

    invoke-virtual {v2, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 620
    array-length v4, p2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v7, v4, :cond_2

    aget v9, p2, v7

    .line 621
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "id_b"

    invoke-virtual {v2, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v10, 0x2

    new-array v12, v10, [Ljava/lang/Object;

    aput-object v5, v12, v6

    aput-object v11, v12, v3

    const-string v11, "%s=? and %s=?"

    .line 622
    invoke-static {v11, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    new-array v10, v10, [Ljava/lang/String;

    .line 623
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v6

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v10, v3

    const-string v9, "group_member"

    .line 622
    invoke-direct {p0, v9, v2, v11, v10}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide v9

    cmp-long v11, v9, v0

    if-lez v11, :cond_1

    add-int/lit8 v8, v8, 0x1

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    int-to-long p1, v8

    return-wide p1

    :cond_3
    :goto_1
    return-wide v0
.end method

.method public insertLoginInfo(IILjava/lang/String;Ljava/lang/String;I)J
    .locals 6

    .line 201
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 202
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 203
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "type"

    invoke-virtual {v2, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p1, "password"

    .line 204
    invoke-virtual {v2, p1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p4, "id"

    invoke-virtual {v2, p4, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 206
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p4, "zone"

    invoke-virtual {v3, p4, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p1, "account"

    .line 207
    invoke-virtual {v3, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p5, 0x2

    new-array v0, p5, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p4, v0, v1

    const/4 p4, 0x1

    aput-object p1, v0, p4

    const-string p1, "%s=? and %s=?"

    .line 208
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v5, p5, [Ljava/lang/String;

    .line 209
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v1

    aput-object p3, v5, p4

    const-string v1, "login_info"

    move-object v0, p0

    .line 210
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertRole(II)J
    .locals 6

    .line 228
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 229
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 230
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "role"

    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 231
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "id"

    invoke-virtual {v3, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p2, 0x1

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v1, v4

    const-string v0, "%s=?"

    .line 232
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-array p2, p2, [Ljava/lang/String;

    .line 233
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v4

    const-string v1, "user_role"

    move-object v0, p0

    move-object v4, v5

    move-object v5, p2

    .line 234
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertService(ILjava/lang/String;)J
    .locals 6

    .line 450
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 451
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "name"

    .line 452
    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "id"

    invoke-virtual {v3, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p2, 0x1

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v1, v4

    const-string v0, "%s=?"

    .line 454
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-array p2, p2, [Ljava/lang/String;

    .line 455
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v4

    const-string v1, "service"

    move-object v0, p0

    move-object v4, v5

    move-object v5, p2

    .line 456
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertUserInfo(ILjava/lang/String;Ljava/lang/String;)J
    .locals 1

    const/4 v0, 0x0

    .line 298
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 6

    .line 284
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 285
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    if-eqz p2, :cond_0

    const-string v0, "account"

    .line 287
    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string p2, "nick_name"

    .line 288
    invoke-virtual {v2, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "avatar"

    .line 289
    invoke-virtual {v2, p2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "id"

    invoke-virtual {v3, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p2, 0x1

    new-array p4, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p3, p4, v0

    const-string p3, "%s=?"

    .line 291
    invoke-static {p3, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v5, p2, [Ljava/lang/String;

    .line 292
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v0

    const-string v1, "user_info"

    move-object v0, p0

    .line 293
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertUserRelation(III)J
    .locals 6

    .line 375
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 376
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 377
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string v0, "relation"

    invoke-virtual {v2, v0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 378
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string v0, "id_a"

    invoke-virtual {v3, v0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 379
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string v1, "id_b"

    invoke-virtual {v3, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p3, 0x2

    new-array v4, p3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const-string v1, "%s=? and %s=?"

    .line 380
    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array p3, p3, [Ljava/lang/String;

    .line 381
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, v5

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, v0

    const-string v1, "user_relation"

    move-object v0, p0

    move-object v5, p3

    .line 382
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertUserServiceInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J
    .locals 6

    .line 501
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 502
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "time_start"

    .line 503
    invoke-virtual {v2, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "time_end"

    .line 504
    invoke-virtual {v2, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "description"

    .line 505
    invoke-virtual {v2, p2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "id"

    invoke-virtual {v3, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p2, 0x1

    new-array p4, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p3, p4, v0

    const-string p3, "%s=?"

    .line 507
    invoke-static {p3, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v5, p2, [Ljava/lang/String;

    .line 508
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v5, v0

    const-string v1, "service_time"

    move-object v0, p0

    .line 509
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertOrUpdate(Ljava/lang/String;Landroid/content/ContentValues;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public insertpushmsg(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)J
    .locals 1

    .line 1129
    :try_start_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pushmsg_title = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "pushmsg_title"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1130
    invoke-direct {p0, p1, p3, p4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->isRecordExist(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x0

    return-wide p1

    .line 1133
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    const/4 p4, 0x0

    .line 1134
    invoke-virtual {p3, p1, p4, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p1

    :catch_0
    move-exception p1

    .line 1137
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method public limitGroupMembersSyn(I[I)I
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id_a"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "id_b"

    aput-object v3, v0, v2

    .line 689
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object p2

    const/4 v3, 0x2

    aput-object p2, v0, v3

    const-string p2, "%s=? and %s not in(%s)"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/String;

    .line 690
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "group_member_status"

    .line 691
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    .line 70
    sget-object v0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->checkTablesForExist(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 2

    const/4 v0, 0x3

    if-lt p3, v0, :cond_3

    const/4 p3, 0x2

    if-ne p3, p2, :cond_0

    .line 78
    sget-object p2, Lcom/yanhua/femv2/sqlite/Tables;->TABLE_LIST:[Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->dropTables(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;)V

    .line 79
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->checkTablesForExist(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void

    .line 82
    :cond_0
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getExistTableList(Landroid/database/sqlite/SQLiteDatabase;)Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 83
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-lez p3, :cond_2

    .line 84
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    new-array p3, p3, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 85
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 86
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 87
    :cond_1
    invoke-virtual {p0, p1, p3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->dropTables(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;)V

    .line 89
    :cond_2
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->checkTablesForExist(Landroid/database/sqlite/SQLiteDatabase;)V

    :cond_3
    return-void
.end method

.method public resetFriends(ILjava/util/List;)J
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)J"
        }
    .end annotation

    .line 395
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    .line 396
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    .line 398
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_0
    const/4 v1, 0x1

    const/4 v3, 0x1

    .line 399
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    const-string v4, ","

    .line 400
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x4

    new-array p2, p2, [Ljava/lang/Object;

    const-string v3, "id_a"

    aput-object v3, p2, v2

    const-string v3, "id_b"

    aput-object v3, p2, v1

    .line 404
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    aput-object v0, p2, v3

    const/4 v0, 0x3

    const-string v4, "relation"

    aput-object v4, p2, v0

    const-string v0, "%s=? and %s not in(%s) and %s=?"

    .line 403
    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array v0, v3, [Ljava/lang/String;

    .line 405
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "user_relation"

    .line 406
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method

.method public resetRelation(ILandroid/util/SparseIntArray;)J
    .locals 6

    .line 412
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 413
    :goto_0
    invoke-virtual {p2}, Landroid/util/SparseIntArray;->size()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "relation"

    if-ge v2, v3, :cond_0

    .line 414
    :try_start_1
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 415
    invoke-virtual {p2, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 416
    invoke-virtual {p2, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    invoke-virtual {p2, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    invoke-virtual {p2, v4}, Landroid/util/SparseIntArray;->get(I)I

    move-result v4

    invoke-virtual {p0, p1, v3, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserRelation(III)J

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 418
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 419
    invoke-virtual {p2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 420
    invoke-virtual {p2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    const/4 v2, 0x1

    const/4 v3, 0x1

    .line 421
    :goto_1
    invoke-virtual {p2}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    if-ge v3, v5, :cond_2

    const-string v5, ","

    .line 422
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 423
    invoke-virtual {p2, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    const-string p2, "%s=? and %s not in(%s) and %s not in(%s)"

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    const-string v5, "id_a"

    aput-object v5, v3, v1

    const-string v5, "id_b"

    aput-object v5, v3, v2

    const/4 v5, 0x2

    .line 427
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v5

    const/4 v0, 0x3

    aput-object v4, v3, v0

    const/4 v0, 0x4

    const-string v4, "0, 2"

    aput-object v4, v3, v0

    .line 426
    invoke-static {p2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/String;

    .line 428
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "user_relation"

    .line 429
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    int-to-long p1, p1

    return-wide p1

    :catch_0
    move-exception p1

    .line 431
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method public searchGroupMember(IILjava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public selectCount(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 7

    const/4 v0, 0x0

    .line 1055
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "select count(*) from %s %s;"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 p1, 0x1

    if-eqz p2, :cond_0

    const-string v5, "where %s"

    new-array v6, p1, [Ljava/lang/Object;

    aput-object p2, v6, v4

    .line 1057
    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, ""

    :goto_0
    aput-object p2, v3, p1

    .line 1056
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1058
    invoke-virtual {v1, p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1060
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1061
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 1062
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    move-exception p1

    if-eqz v0, :cond_2

    .line 1066
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1067
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, -0x1

    return p1
.end method

.method public selectpushmsg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p4, :cond_1

    .line 1100
    array-length v2, p4

    if-lez v2, :cond_1

    .line 1101
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1102
    aget-object v3, p4, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    .line 1103
    :goto_0
    array-length v4, p4

    if-ge v3, v4, :cond_0

    const-string v4, ","

    .line 1104
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1105
    aget-object v4, p4, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1107
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_1

    :cond_1
    const-string p4, "*"

    :goto_1
    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p4, v2, v0

    aput-object p1, v2, v1

    const/4 p1, 0x2

    const-string p4, ""

    if-eqz p2, :cond_2

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p2, v3, v0

    const-string p2, "where %s"

    .line 1111
    invoke-static {p2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_2
    move-object p2, p4

    :goto_2
    aput-object p2, v2, p1

    const/4 p1, 0x3

    if-eqz p5, :cond_3

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p5, p2, v0

    const-string p4, "order by %s"

    .line 1112
    invoke-static {p4, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    :cond_3
    aput-object p4, v2, p1

    const/4 p1, 0x4

    if-eqz p5, :cond_5

    if-eqz p6, :cond_4

    goto :goto_3

    :cond_4
    const-string p6, "ASC"

    goto :goto_3

    :cond_5
    const-string p6, "id"

    :goto_3
    aput-object p6, v2, p1

    const-string p1, "select %s from %s %s %s %s"

    .line 1110
    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1114
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " limit 400"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1115
    invoke-direct {p0, p1, p3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->select(Ljava/lang/String;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public showTableData(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, p1, v0, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->showTableData(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public showTableData(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 9

    .line 138
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 140
    sget-object v1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string v5, "------------------%s------------------"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x2

    const/4 v3, 0x0

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v5, "select * from %s %s"

    new-array v6, v1, [Ljava/lang/Object;

    aput-object p1, v6, v4

    aput-object p2, v6, v2

    .line 145
    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    const-string p2, "select * from %s"

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p1, p3, v4

    .line 143
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    :goto_1
    move-object v3, p1

    .line 146
    invoke-interface {v3}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object p1

    .line 147
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 148
    array-length p3, p1

    const/4 v0, 0x0

    :goto_2
    const/16 v5, 0x9

    if-ge v0, p3, :cond_2

    aget-object v6, p1, v0

    .line 149
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 152
    :cond_2
    sget-object p3, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    if-lez p3, :cond_3

    .line 154
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    sub-int/2addr p3, v2

    invoke-virtual {p2, v4, p3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 155
    :cond_3
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result p3

    .line 156
    sget-object v0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "rows:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    :goto_3
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-eqz p3, :cond_8

    .line 158
    array-length p3, p1

    const/4 v0, 0x0

    :goto_4
    if-ge v0, p3, :cond_7

    aget-object v6, p1, v0

    .line 159
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 160
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getType(I)I

    move-result v7

    if-eq v7, v2, :cond_6

    if-eq v7, v1, :cond_5

    const/4 v8, 0x3

    if-eq v7, v8, :cond_4

    const-string v6, ""

    .line 171
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 168
    :cond_4
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 165
    :cond_5
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getFloat(I)F

    move-result v6

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 162
    :cond_6
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 173
    :goto_5
    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_7
    const/16 p3, 0xa

    .line 175
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 177
    :cond_8
    sget-object p1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    .line 180
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    if-eqz v3, :cond_9

    .line 182
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_9
    :goto_6
    return-void
.end method

.method public showTableList()V
    .locals 5

    const/4 v0, 0x0

    .line 111
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "select name from sqlite_master where type=\'table\'"

    .line 112
    invoke-virtual {v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 113
    sget-object v1, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    const-string v2, "------------------List tables------------------"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    .line 115
    sget-object v2, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Tables: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 117
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 118
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x9

    .line 119
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 121
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 122
    sget-object v2, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 125
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 126
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 127
    sget-object v0, Lcom/yanhua/femv2/sqlite/SqliteHelper;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public synAdepts([I)J
    .locals 2

    const-string v0, "adept"

    .line 461
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->synAdeptOrServices(Ljava/lang/String;[I)J

    move-result-wide v0

    return-wide v0
.end method

.method public synRoles(I[I)I
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "role"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "id"

    aput-object v3, v0, v2

    .line 255
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->array2string([I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v0, v4

    const-string v3, "%s=? and %s not in(%s)"

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/String;

    .line 256
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    const-string v4, "user_role"

    .line 258
    invoke-direct {p0, v4, v0, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    if-eqz p2, :cond_3

    .line 260
    array-length v0, p2

    if-lez v0, :cond_3

    if-le p1, v2, :cond_3

    const/4 v0, 0x0

    .line 261
    :goto_0
    array-length v3, p2

    if-ge v0, v3, :cond_3

    .line 262
    aget v3, p2, v0

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getRole(I)I

    move-result v3

    if-ne v3, p1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v4, -0x1

    if-ne v4, v3, :cond_1

    move v3, p1

    goto :goto_1

    :cond_1
    if-le v3, v2, :cond_2

    const/4 v3, 0x0

    .line 276
    :goto_1
    aget v4, p2, v0

    invoke-virtual {p0, v4, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertRole(II)J

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public synServices([I)J
    .locals 2

    const-string v0, "service"

    .line 466
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->synAdeptOrServices(Ljava/lang/String;[I)J

    move-result-wide v0

    return-wide v0
.end method

.method public updateGroupInfo(ILjava/lang/String;Ljava/lang/Object;)I
    .locals 10

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id_a"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 632
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v0, [Ljava/lang/String;

    .line 633
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v9, v2

    const-string v5, "group_info"

    move-object v4, p0

    move-object v6, p2

    move-object v7, p3

    .line 632
    invoke-direct/range {v4 .. v9}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public updateLoginPassword(ILjava/lang/String;)I
    .locals 4

    .line 303
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "password"

    .line 304
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    new-array v1, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 305
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array p2, p2, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v2

    const-string p1, "login_info"

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public updateUserInfo(ILjava/lang/String;Ljava/lang/Object;)I
    .locals 10

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "id"

    aput-object v3, v1, v2

    const-string v3, "%s=?"

    .line 327
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v0, [Ljava/lang/String;

    .line 328
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v9, v2

    const-string v5, "user_info"

    move-object v4, p0

    move-object v6, p2

    move-object v7, p3

    .line 327
    invoke-direct/range {v4 .. v9}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public updateUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)J
    .locals 2

    .line 311
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "nick_name"

    .line 312
    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "avatar"

    .line 313
    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "real_name"

    .line 314
    invoke-virtual {v0, p2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "sex"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string p2, "contact"

    .line 316
    invoke-virtual {v0, p2, p6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "email"

    .line 317
    invoke-virtual {v0, p2, p7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "company"

    .line 318
    invoke-virtual {v0, p2, p8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "address"

    .line 319
    invoke-virtual {v0, p2, p9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, -0x1

    if-le p10, p2, :cond_0

    .line 321
    invoke-static {p10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "zone"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_0
    const/4 p2, 0x1

    new-array p3, p2, [Ljava/lang/Object;

    const/4 p4, 0x0

    const-string p5, "id"

    aput-object p5, p3, p4

    const-string p5, "%s=?"

    .line 322
    invoke-static {p5, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-array p2, p2, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, p4

    const-string p1, "user_info"

    invoke-direct {p0, p1, v0, p3, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method

.method public updateUserServiceInfo(ILjava/lang/String;Ljava/lang/String;)I
    .locals 3

    .line 514
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 515
    invoke-virtual {v0, p2, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    new-array p3, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "id"

    aput-object v2, p3, v1

    const-string v2, "%s=?"

    .line 516
    invoke-static {v2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-array p2, p2, [Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v1

    const-string p1, "service_time"

    invoke-direct {p0, p1, v0, p3, p2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public updatepushmsgreadstate(Ljava/lang/String;Ljava/lang/String;)I
    .locals 7

    .line 1118
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "pushmsg_read"

    const-string v1, "1"

    .line 1119
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "pushmsg_title"

    aput-object v4, v1, v3

    const/4 v4, 0x1

    const-string v5, "pushmsg_content"

    aput-object v5, v1, v4

    const-string v5, "%s=? and %s=?"

    .line 1120
    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-array v6, v0, [Ljava/lang/String;

    aput-object p1, v6, v3

    aput-object p2, v6, v4

    const-string v1, "pushmsg"

    const-string p1, ""

    move-object v0, p0

    move-object v3, v5

    move-object v4, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public updatepushmsgreadstatebytype(Ljava/lang/String;)I
    .locals 6

    .line 1123
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v0, "pushmsg_read"

    const-string v1, "1"

    .line 1124
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "pushmsg_title"

    aput-object v4, v1, v3

    const-string v4, "%s=? "

    .line 1125
    invoke-static {v4, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v0, [Ljava/lang/String;

    aput-object p1, v5, v3

    const-string v1, "pushmsg"

    const-string p1, ""

    move-object v0, p0

    move-object v3, v4

    move-object v4, v5

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method
