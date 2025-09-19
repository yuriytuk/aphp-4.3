<?php

abstract class NewDatabaseWrapper implements DatabaseWrapper
{
    protected PDO $pdo;
    protected string $tableName;
    protected string $primaryKey = 'id';

    public function __construct(PDO $pdo)
    {
        $this->pdo = $pdo;
    }

    public function insert(array $tableColumns, array $values): array
    {
        $columns = implode(', ', $tableColumns);
        $placeholders = implode(', ', array_fill(0, count($values), '?'));
        
        $sql = "INSERT INTO {$this->tableName} ($columns) VALUES ($placeholders)";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute($values);
        
        $lastId = $this->pdo->lastInsertId();
        return $this->find((int)$lastId);
    }

    public function update(int $id, array $values): array
    {
        $setParts = [];
        foreach ($values as $column => $value) {
            $setParts[] = "$column = ?";
        }
        
        $sql = "UPDATE {$this->tableName} SET " . implode(', ', $setParts) . " WHERE {$this->primaryKey} = ?";
        $stmt = $this->pdo->prepare($sql);
        
        $params = array_values($values);
        $params[] = $id;
        
        $stmt->execute($params);
        
        return $this->find($id);
    }

    public function find(int $id): array
    {
        $sql = "SELECT * FROM {$this->tableName} WHERE {$this->primaryKey} = ?";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute([$id]);
        
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        return $result ?: [];
    }

    public function delete(int $id): bool
    {
        $sql = "DELETE FROM {$this->tableName} WHERE {$this->primaryKey} = ?";
        $stmt = $this->pdo->prepare($sql);
        return $stmt->execute([$id]);
    }
}
